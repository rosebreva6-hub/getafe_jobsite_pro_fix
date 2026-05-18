<?php
/**
 * Auto-Archive Function for Support Tickets
 * Automatically archives closed tickets older than 30 days
 */

function auto_archive_old_tickets() {
    global $conn;
    
    // Get tickets that were closed 30+ days ago and NOT archived
    $sql = "SELECT id, ticket_id, status 
            FROM support_tickets 
            WHERE status = 'closed' 
            AND archived_at IS NULL 
            AND updated_at <= DATE_SUB(NOW(), INTERVAL 30 DAY)";
    
    $result = $conn->query($sql);
    
    if (!$result) {
        return [
            'success' => false,
            'message' => 'Database error: ' . $conn->error,
            'archived_count' => 0
        ];
    }
    
    $archived_count = 0;
    $archived_tickets = [];
    
    if ($result->num_rows > 0) {
        while ($ticket = $result->fetch_assoc()) {
            // Update ticket to mark as archived
            $ticket_id = (int)$ticket['id'];
            $update_sql = "UPDATE support_tickets 
                          SET archived_at = NOW() 
                          WHERE id = $ticket_id";
            
            if ($conn->query($update_sql)) {
                $archived_count++;
                $archived_tickets[] = $ticket['ticket_id'];
                
                // Log the action
                log_action('auto_archive_ticket', 'Auto-archived old ticket: ' . $ticket['ticket_id']);
            }
        }
    }
    
    return [
        'success' => true,
        'message' => "Successfully archived $archived_count old tickets",
        'archived_count' => $archived_count,
        'archived_tickets' => $archived_tickets
    ];
}

/**
 * Get statistics for archived vs active tickets
 */
function get_ticket_statistics() {
    global $conn;
    
    $stats = [
        'total_tickets' => 0,
        'open_tickets' => 0,
        'in_progress_tickets' => 0,
        'closed_tickets' => 0,
        'archived_tickets' => 0,
        'closed_not_archived' => 0,
        'pending_archive' => 0
    ];
    
    // Total tickets
    $result = $conn->query("SELECT COUNT(*) as count FROM support_tickets");
    $stats['total_tickets'] = $result->fetch_assoc()['count'];
    
    // Open
    $result = $conn->query("SELECT COUNT(*) as count FROM support_tickets WHERE status = 'open'");
    $stats['open_tickets'] = $result->fetch_assoc()['count'];
    
    // In Progress
    $result = $conn->query("SELECT COUNT(*) as count FROM support_tickets WHERE status = 'in_progress'");
    $stats['in_progress_tickets'] = $result->fetch_assoc()['count'];
    
    // Closed (not archived)
    $result = $conn->query("SELECT COUNT(*) as count FROM support_tickets WHERE status = 'closed' AND archived_at IS NULL");
    $stats['closed_tickets'] = $result->fetch_assoc()['count'];
    
    // Archived
    $result = $conn->query("SELECT COUNT(*) as count FROM support_tickets WHERE archived_at IS NOT NULL");
    $stats['archived_tickets'] = $result->fetch_assoc()['count'];
    
    // Pending Archive (closed 30+ days but not archived)
    $result = $conn->query("SELECT COUNT(*) as count FROM support_tickets 
                           WHERE status = 'closed' 
                           AND archived_at IS NULL 
                           AND updated_at <= DATE_SUB(NOW(), INTERVAL 30 DAY)");
    $stats['pending_archive'] = $result->fetch_assoc()['count'];
    
    return $stats;
}

/**
 * Get all archived tickets (paginated)
 */
function get_archived_tickets($offset = 0, $limit = 20) {
    global $conn;
    
    $sql = "SELECT * FROM support_tickets 
            WHERE archived_at IS NOT NULL 
            ORDER BY archived_at DESC 
            LIMIT $offset, $limit";
    
    return $conn->query($sql);
}

/**
 * Restore an archived ticket
 */
function restore_archived_ticket($ticket_id) {
    global $conn;
    
    $ticket_id = (int)$ticket_id;
    $sql = "UPDATE support_tickets 
            SET archived_at = NULL 
            WHERE id = $ticket_id";
    
    if ($conn->query($sql)) {
        log_action('restore_archived_ticket', 'Restored archived ticket ID: ' . $ticket_id);
        return true;
    }
    return false;
}

/**
 * Permanently delete archived tickets (older than 1 year)
 */
function delete_old_archived_tickets($days = 365) {
    global $conn;
    
    $sql = "DELETE FROM support_tickets 
            WHERE archived_at IS NOT NULL 
            AND archived_at <= DATE_SUB(NOW(), INTERVAL $days DAY)";
    
    if ($conn->query($sql)) {
        $deleted_count = $conn->affected_rows;
        log_action('delete_old_archived', "Permanently deleted $deleted_count archived tickets older than $days days");
        return $deleted_count;
    }
    return 0;
}
?>
