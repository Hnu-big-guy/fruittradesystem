package com.js.fruit_trade_system.config;

import ch.qos.logback.classic.LoggerContext;
import lombok.extern.slf4j.Slf4j;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.Comparator;
import java.util.stream.Stream;

/**
 * 日志清理 - JVM关闭钩子
 * 特性：
 * 1. 先停止Logback释放文件句柄
 * 2. 只删除文件，保留日志目录
 * 3. 重试机制处理文件占用
 * 4. 支持Windows和Linux系统强制删除
 * 5. 详细的删除统计信息
 *
 * @author Zhang
 * @since 2.0
 */
@Slf4j
@Component
public class LogCleanupConfig implements CommandLineRunner {

    @Value("${logging.file.path:logs}")
    private String logPath;

    @Value("${log.cleanup.enabled:true}")
    private boolean cleanupEnabled;

    @Value("${log.cleanup.max-retries:3}")
    private int maxRetries;

    @Value("${log.cleanup.retry-delay-ms:200}")
    private long retryDelayMs;

    @Value("${log.cleanup.force-delete:true}")
    private boolean forceDelete;

    /**
     * 操作系统类型
     */
    private enum OSType {
        WINDOWS, LINUX, MAC, OTHER
    }

    @Override
    public void run(String... args) {
        if (!cleanupEnabled) {
            log.info("日志清理功能已禁用");
            return;
        }

        Runtime.getRuntime().addShutdownHook(new Thread(() -> {
            System.out.println("========== JVM正在关闭，清理日志文件 ==========");
            System.out.println("配置 - 路径: " + logPath + ", 最大重试: " + maxRetries + ", 重试间隔: " + retryDelayMs + "ms");
            System.out.println("系统 - " + getOSType() + ", 强制删除: " + (forceDelete ? "启用" : "禁用"));

            try {
                // 步骤1：停止Logback
                stopLogback();

                // 步骤2：等待文件句柄释放
                Thread.sleep(500);

                // 步骤3：删除日志文件（保留目录）
                DeleteResult result = deleteLogFilesKeepDirectory(logPath);

                // 步骤4：输出统计信息
                System.out.println("========================================");
                System.out.println("删除统计:");
                System.out.println("  成功: " + result.successCount + " 个文件");
                System.out.println("  失败: " + result.failCount + " 个文件");
                System.out.println("  总计: " + result.totalCount + " 个项目");
                System.out.println("========================================");

                if (result.failCount == 0) {
                    System.out.println("日志文件清理完成");
                } else {
                    System.out.println("日志文件清理完成，但有 " + result.failCount + " 个文件删除失败");
                }

            } catch (Exception e) {
                System.err.println("日志清理失败: " + e.getMessage());
                e.printStackTrace();
            }

            System.out.println("========== 日志清理结束 ==========");
        }, "LogCleanupThread"));

        log.info("已注册日志清理关闭钩子 - 路径: {}, 系统: {}, 重试: {}次",
                logPath, getOSType(), maxRetries);
    }

    /**
     * 停止Logback日志系统
     */
    private void stopLogback() {
        try {
            System.out.println("正在停止Logback日志系统...");
            LoggerContext loggerContext = (LoggerContext) LoggerFactory.getILoggerFactory();
            loggerContext.stop();
            System.out.println("Logback已停止");
        } catch (Exception e) {
            System.err.println("停止Logback失败: " + e.getMessage());
        }
    }

    /**
     * 删除日志文件，但保留目录结构
     */
    private DeleteResult deleteLogFilesKeepDirectory(String logPath) throws Exception {
        DeleteResult result = new DeleteResult();
        File logDir = new File(logPath);

        if (!logDir.exists()) {
            System.out.println("日志目录不存在: " + logPath);
            return result;
        }

        if (!logDir.isDirectory()) {
            System.out.println("指定路径不是目录: " + logPath);
            return result;
        }

        Path dirPath = Paths.get(logPath);

        try (Stream<Path> walk = Files.walk(dirPath)) {
            // 获取所有路径，过滤掉根目录
            var pathList = walk
                    .filter(path -> !path.equals(dirPath))  // 排除根目录本身
                    .sorted(Comparator.reverseOrder())      // 先处理深层文件
                    .toList();

            result.totalCount = pathList.size();
            System.out.println("发现 " + result.totalCount + " 个项目");

            for (Path path : pathList) {
                if (Files.isDirectory(path)) {
                    // 是目录：检查是否为空，空目录可以删除（子目录）
                    File dir = path.toFile();
                    String[] contents = dir.list();

                    if (contents != null && contents.length == 0) {
                        // 空目录，尝试删除
                        if (deleteWithRetry(path)) {
                            result.successCount++;
                            System.out.println("  🗑️  " + path.getFileName() + " (空目录)");
                        } else {
                            result.skipCount++;
                            System.out.println("  📁 " + path.getFileName() + " (空目录删除失败，保留)");
                        }
                    } else {
                        // 非空目录，保留
                        result.skipCount++;
                        System.out.println("  📁 " + path.getFileName() + " (目录，保留)");
                    }
                } else {
                    // 是文件：删除
                    if (deleteWithRetry(path)) {
                        result.successCount++;
                        System.out.println(path.getFileName());
                    } else {
                        result.failCount++;
                        System.err.println(path.getFileName() + " (删除失败)");
                    }
                }
            }
        }

        return result;
    }

    /**
     * 带重试机制的文件删除
     */
    private boolean deleteWithRetry(Path path) {
        for (int attempt = 1; attempt <= maxRetries; attempt++) {
            try {
                Files.delete(path);
                return true;
            } catch (IOException e) {
                if (attempt < maxRetries) {
                    // 还有重试机会
                    try {
                        if (attempt == 1) {
                            System.out.println("重试删除: " + path.getFileName());
                        }
                        Thread.sleep(retryDelayMs);
                    } catch (InterruptedException ie) {
                        Thread.currentThread().interrupt();
                        return false;
                    }
                } else {
                    // 最后一次尝试：使用系统命令强制删除
                    if (forceDelete) {
                        return forceDeleteByOS(path);
                    }
                    return false;
                }
            }
        }
        return false;
    }

    /**
     * 根据操作系统类型强制删除
     */
    private boolean forceDeleteByOS(Path path) {
        OSType osType = getOSType();

        switch (osType) {
            case WINDOWS:
                return forceDeleteOnWindows(path);
            case LINUX:
            case MAC:
                return forceDeleteOnLinux(path);
            default:
                System.err.println("不支持的操作系统，无法强制删除");
                return false;
        }
    }

    /**
     * Windows系统强制删除
     */
    private boolean forceDeleteOnWindows(Path path) {
        try {
            File file = path.toFile();
            String command;

            if (file.isDirectory()) {
                // 目录：使用 rd 命令
                command = "cmd /c rd /s /q \"" + path.toAbsolutePath() + "\"";
            } else {
                // 文件：使用 del 命令
                command = "cmd /c del /f /q \"" + path.toAbsolutePath() + "\"";
            }

            Process process = Runtime.getRuntime().exec(command);
            int exitCode = process.waitFor();

            // 检查是否删除成功
            if (exitCode == 0 && !Files.exists(path)) {
                System.out.println("Windows强制删除成功: " + path.getFileName());
                return true;
            } else {
                System.err.println("Windows强制删除失败, 退出码: " + exitCode);
                return false;
            }
        } catch (Exception e) {
            System.err.println("Windows强制删除异常: " + e.getMessage());
            return false;
        }
    }

    /**
     * Linux系统强制删除
     */
    private boolean forceDeleteOnLinux(Path path) {
        try {
            File file = path.toFile();
            String command;

            if (file.isDirectory()) {
                // 目录：使用 rm -rf 命令
                command = "rm -rf \"" + path.toAbsolutePath() + "\"";
            } else {
                // 文件：使用 rm -f 命令
                command = "rm -f \"" + path.toAbsolutePath() + "\"";
            }

            // 执行命令
            Process process = Runtime.getRuntime().exec(new String[]{"/bin/sh", "-c", command});
            int exitCode = process.waitFor();

            // 检查是否删除成功
            if (exitCode == 0 && !Files.exists(path)) {
                System.out.println("Linux强制删除成功: " + path.getFileName());
                return true;
            } else {
                System.err.println("Linux强制删除失败, 退出码: " + exitCode);

                // 尝试修改权限后再删除
                return tryChmodAndDelete(path);
            }
        } catch (Exception e) {
            System.err.println("Linux强制删除异常: " + e.getMessage());
            return tryChmodAndDelete(path);
        }
    }

    /**
     * Linux: 修改权限后尝试删除
     */
    private boolean tryChmodAndDelete(Path path) {
        try {
            System.out.println("尝试修改权限: " + path.getFileName());

            // 给文件赋予完全权限
            String chmodCommand = "chmod 777 \"" + path.toAbsolutePath() + "\"";
            Process chmodProcess = Runtime.getRuntime().exec(new String[]{"/bin/sh", "-c", chmodCommand});
            chmodProcess.waitFor();

            // 再次尝试删除
            String rmCommand = path.toFile().isDirectory()
                    ? "rm -rf \"" + path.toAbsolutePath() + "\""
                    : "rm -f \"" + path.toAbsolutePath() + "\"";
            Process rmProcess = Runtime.getRuntime().exec(new String[]{"/bin/sh", "-c", rmCommand});
            int exitCode = rmProcess.waitFor();

            if (exitCode == 0 && !Files.exists(path)) {
                System.out.println("修改权限后删除成功: " + path.getFileName());
                return true;
            }
        } catch (Exception e) {
            System.err.println("修改权限删除失败: " + e.getMessage());
        }
        return false;
    }

    /**
     * 获取操作系统类型
     */
    private OSType getOSType() {
        String os = System.getProperty("os.name").toLowerCase();

        if (os.contains("win")) {
            return OSType.WINDOWS;
        } else if (os.contains("nix") || os.contains("nux") || os.contains("aix")) {
            return OSType.LINUX;
        } else if (os.contains("mac")) {
            return OSType.MAC;
        } else {
            return OSType.OTHER;
        }
    }

    /**
     * 删除结果统计
     */
    private static class DeleteResult {
        int totalCount = 0;      // 总项目数
        int successCount = 0;    // 删除成功数
        int failCount = 0;       // 删除失败数
        int skipCount = 0;       // 跳过数（目录）
    }
}