<?php
/**
 * Cron Job for Auto-Archive Support Tickets
 * This script should be run daily via cron job
 * 
 * Linux Cron Setup:
 * 0 2 * * * /usr/bin/php /var/www/html/JobsitePro/cron/auto-archive-tickets.php
 * 
 * Windows Task Scheduler:
 * php C:\xampp\htdocs\JobsitePro\cron\auto-archive-tickets.php
 */

require_once __DIR__ . '/../config/config.php';
require_once __DIR__ . '/../includes/auto-archive.php';

// Verify this is being run from CLI only (prevent direct web access)
if (php_sapi_name() !== 'cli') {
    http_response_code(403);
    die('This script can only be run from command line');
}

// Log file path
$log_file = __DIR__ . '/../logs/auto-archive.log';

// Ensure logs directory exists
if (!is_dir(dirname($log_file))) {
    mkdir(dirname($log_file), 0755, true);
}

// Run auto-archive
$result = auto_archive_old_tickets();

// Format log message
$timestamp = date('Y-m-d H:i:s');
$log_message = "[$timestamp] " . ($result['success'] ? 'SUCCESS' : 'ERROR') . ": " . $result['message'];

if ($result['success'] && $result['archived_count'] > 0) {
    $log_message .= " | Archived Tickets: " . implode(', ', $result['archived_tickets']);
}

// Write to log file
file_put_contents($log_file, $log_message . PHP_EOL, FILE_APPEND);

// Also output to console for debugging
echo $log_message . PHP_EOL;

// Exit with status code
exit($result['success'] ? 0 : 1);
?>
