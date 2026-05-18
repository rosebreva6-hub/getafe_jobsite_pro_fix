<?php
require_once '../../config/config.php';
requireAdmin();
require_once '../../includes/auto-archive.php';

// Handle manual archive action
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    if (!verify_csrf_token($_POST['csrf_token'] ?? '')) {
        die('Security error');
    }
    
    $action = $_POST['action'] ?? '';
    
    if ($action === 'archive_now') {
        // Manually trigger archiving
        $result = auto_archive_old_tickets();
        $_SESSION['success'] = $result['message'] . " ({$result['archived_count']} tickets)";
        log_action('manual_archive', 'Manually triggered auto-archive: ' . $result['archived_count'] . ' tickets archived');
    } elseif ($action === 'restore') {
        $ticket_id = (int)$_POST['ticket_id'];
        if (restore_archived_ticket($ticket_id)) {
            $_SESSION['success'] = 'Ticket restored from archive.';
        } else {
            $_SESSION['error'] = 'Failed to restore ticket.';
        }
    }
    
    header("Location: archive-tickets.php");
    exit();
}

// Get statistics
$stats = get_ticket_statistics();

// Pagination
$page = (int)($_GET['page'] ?? 1);
$per_page = 20;
$offset = ($page - 1) * $per_page;

// Get total archived tickets
$total_result = $conn->query("SELECT COUNT(*) as count FROM support_tickets WHERE archived_at IS NOT NULL");
$total_archived = $total_result->fetch_assoc()['count'];
$total_pages = ceil($total_archived / $per_page);

// Get archived tickets
$archived_tickets = get_archived_tickets($offset, $per_page);

$page_title = 'Archived Support Tickets - Admin';
require_once '../../includes/header.php';
?>

<div class="container">
    <?php require_once '../../includes/navbar.php'; ?>
    
    <div class="admin-wrap">
        <div class="admin-head">
            <h1>📦 Archived Support Tickets</h1>
            <a href="manage-support-tickets.php" class="btn btn-secondary">← Back to Tickets</a>
        </div>

        <?php if ($_SESSION['success'] ?? false): ?>
            <div class="alert alert-success"><?php echo $_SESSION['success']; unset($_SESSION['success']); ?></div>
        <?php endif; ?>
        
        <?php if ($_SESSION['error'] ?? false): ?>
            <div class="alert alert-danger"><?php echo $_SESSION['error']; unset($_SESSION['error']); ?></div>
        <?php endif; ?>

        <!-- Statistics Cards -->
        <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 15px; margin-bottom: 30px;">
            <div class="admin-card" style="text-align: center; padding: 20px; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white;">
                <h3 style="margin: 0; font-size: 28px;"><?php echo $stats['total_tickets']; ?></h3>
                <p style="margin: 8px 0 0 0; opacity: 0.9;">Total Tickets</p>
            </div>
            
            <div class="admin-card" style="text-align: center; padding: 20px; background: linear-gradient(135deg, #fbbf24 0%, #f59e0b 100%); color: white;">
                <h3 style="margin: 0; font-size: 28px;"><?php echo $stats['open_tickets']; ?></h3>
                <p style="margin: 8px 0 0 0; opacity: 0.9;">Open Tickets</p>
            </div>
            
            <div class="admin-card" style="text-align: center; padding: 20px; background: linear-gradient(135deg, #60a5fa 0%, #3b82f6 100%); color: white;">
                <h3 style="margin: 0; font-size: 28px;"><?php echo $stats['in_progress_tickets']; ?></h3>
                <p style="margin: 8px 0 0 0; opacity: 0.9;">In Progress</p>
            </div>
            
            <div class="admin-card" style="text-align: center; padding: 20px; background: linear-gradient(135deg, #34d399 0%, #10b981 100%); color: white;">
                <h3 style="margin: 0; font-size: 28px;"><?php echo $stats['closed_tickets']; ?></h3>
                <p style="margin: 8px 0 0 0; opacity: 0.9;">Closed (Active)</p>
            </div>
            
            <div class="admin-card" style="text-align: center; padding: 20px; background: linear-gradient(135deg, #a78bfa 0%, #8b5cf6 100%); color: white;">
                <h3 style="margin: 0; font-size: 28px;"><?php echo $stats['archived_tickets']; ?></h3>
                <p style="margin: 8px 0 0 0; opacity: 0.9;">Archived</p>
            </div>
            
            <div class="admin-card" style="text-align: center; padding: 20px; background: linear-gradient(135deg, #f87171 0%, #ef4444 100%); color: white;">
                <h3 style="margin: 0; font-size: 28px;"><?php echo $stats['pending_archive']; ?></h3>
                <p style="margin: 8px 0 0 0; opacity: 0.9;">Pending Archive</p>
            </div>
        </div>

        <!-- Manual Archive Button -->
        <div class="admin-card" style="margin-bottom: 20px; padding: 15px; background: #f0f9ff; border-left: 4px solid #0284c7;">
            <form method="POST" style="display: flex; gap: 10px; align-items: center;">
                <input type="hidden" name="csrf_token" value="<?php echo generate_csrf_token(); ?>">
                <input type="hidden" name="action" value="archive_now">
                <p style="margin: 0; flex: 1;">
                    <strong>⏱️ Pending Archive:</strong> <?php echo $stats['pending_archive']; ?> closed ticket(s) ready to be archived (older than 30 days)
                </p>
                <button type="submit" class="btn btn-primary">Archive Now</button>
            </form>
        </div>

        <!-- Archived Tickets Table -->
        <div class="admin-card">
            <h2 style="margin-top: 0; font-size: 18px;">📦 Archived Tickets (<?php echo $total_archived; ?> total)</h2>
            
            <div class="table-wrap">
                <table class="admin-table">
                    <thead>
                        <tr>
                            <th>Ticket ID</th>
                            <th>From</th>
                            <th>Subject</th>
                            <th>Closed Date</th>
                            <th>Archived Date</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <?php if ($archived_tickets && $archived_tickets->num_rows > 0): ?>
                            <?php while ($ticket = $archived_tickets->fetch_assoc()): ?>
                                <tr style="opacity: 0.8;">
                                    <td><strong>#<?php echo htmlspecialchars($ticket['ticket_id']); ?></strong></td>
                                    <td>
                                        <strong><?php echo htmlspecialchars($ticket['name']); ?></strong><br>
                                        <small style="color: #999;"><?php echo htmlspecialchars($ticket['email']); ?></small>
                                    </td>
                                    <td>
                                        <div style="max-width: 300px;">
                                            <?php echo htmlspecialchars(substr($ticket['subject'], 0, 50)); ?>
                                            <?php if (strlen($ticket['subject']) > 50): ?>...<?php endif; ?>
                                        </div>
                                    </td>
                                    <td><small><?php echo date('M d, Y H:i', strtotime($ticket['updated_at'])); ?></small></td>
                                    <td><small><?php echo date('M d, Y H:i', strtotime($ticket['archived_at'])); ?></small></td>
                                    <td>
                                        <a href="view-support-ticket.php?id=<?php echo $ticket['id']; ?>" class="btn btn-sm btn-primary">View</a>
                                        
                                        <form method="POST" style="display: inline;">
                                            <input type="hidden" name="csrf_token" value="<?php echo generate_csrf_token(); ?>">
                                            <input type="hidden" name="action" value="restore">
                                            <input type="hidden" name="ticket_id" value="<?php echo $ticket['id']; ?>">
                                            <button type="submit" class="btn btn-sm btn-success" onclick="return confirm('Restore this ticket from archive?')">Restore</button>
                                        </form>
                                    </td>
                                </tr>
                            <?php endwhile; ?>
                        <?php else: ?>
                            <tr><td colspan="6" class="muted" style="text-align: center; padding: 40px; color: #999;">No archived tickets yet.</td></tr>
                        <?php endif; ?>
                    </tbody>
                </table>
            </div>
            
            <!-- Pagination -->
            <?php if ($total_pages > 1): ?>
                <div style="display: flex; justify-content: center; gap: 10px; margin-top: 20px; padding-top: 20px; border-top: 1px solid #f0f0f0;">
                    <?php for ($i = 1; $i <= $total_pages; $i++): ?>
                        <a href="?page=<?php echo $i; ?>" class="btn <?php echo $page === $i ? 'btn-primary' : 'btn-secondary'; ?>" style="padding: 8px 12px; font-size: 12px;">
                            <?php echo $i; ?>
                        </a>
                    <?php endfor; ?>
                </div>
            <?php endif; ?>
        </div>

        <!-- Information Box -->
        <div class="admin-card" style="margin-top: 20px; background: #f9fafb; border-left: 4px solid #6b7280;">
            <h3 style="margin-top: 0; color: #374151;">📋 About Archiving</h3>
            <ul style="margin: 10px 0; padding-left: 20px; line-height: 1.8;">
                <li><strong>Automatic:</strong> Closed tickets are automatically archived after 30 days</li>
                <li><strong>Archive Date:</strong> Shows when the ticket was moved to archive</li>
                <li><strong>Restore:</strong> You can restore archived tickets back to active status</li>
                <li><strong>Database Space:</strong> Archived tickets are still kept in database for record-keeping</li>
                <li><strong>Manual Archive:</strong> Use the "Archive Now" button to manually trigger archiving for eligible tickets</li>
            </ul>
        </div>
    </div>
</div>

<?php require_once '../../includes/footer.php'; ?>
</body>
</html>
