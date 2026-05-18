# Auto-Archive Support Tickets - Setup Guide

## 🎯 Overview
This system automatically archives closed support tickets after 30 days, keeping your dashboard clean while maintaining records for compliance.

---

## 📋 Step-by-Step Implementation

### **Step 1: Update Database Schema**

Run this SQL query on your database:

```sql
-- Add archive functionality to support_tickets table
ALTER TABLE `support_tickets` 
ADD COLUMN `archived_at` DATETIME DEFAULT NULL AFTER `updated_at`;

-- Add indexes for better performance
CREATE INDEX idx_archived_at ON support_tickets(archived_at);
CREATE INDEX idx_status_archived ON support_tickets(status, archived_at);
CREATE INDEX idx_auto_archive ON support_tickets(status, updated_at, archived_at);