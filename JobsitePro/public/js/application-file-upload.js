/**
 * Application File Upload Handler
 * Handles resume upload during application and attachments in conversation
 */

class ApplicationFileUploader {
    constructor(appId, csrfToken) {
        this.appId = appId;
        this.csrfToken = csrfToken;
        this.maxFileSize = 5 * 1024 * 1024; // 5MB
        this.allowedTypes = ['pdf', 'doc', 'docx', 'txt', 'jpg', 'jpeg', 'png'];
    }

    /**
     * Validate file before upload
     */
    validateFile(file) {
        // Check file size
        if (file.size > this.maxFileSize) {
            return { valid: false, error: `File size exceeds 5MB limit. Your file: ${(file.size / 1024 / 1024).toFixed(2)}MB` };
        }

        // Check file type
        const fileExt = file.name.split('.').pop().toLowerCase();
        if (!this.allowedTypes.includes(fileExt)) {
            return { valid: false, error: `File type not allowed. Allowed: ${this.allowedTypes.join(', ')}` };
        }

        return { valid: true };
    }

    /**
     * Upload file to server
     */
    async uploadFile(file, onProgress = null) {
        // Validate first
        const validation = this.validateFile(file);
        if (!validation.valid) {
            return { success: false, error: validation.error };
        }

        const formData = new FormData();
        formData.append('action', 'upload_attachment');
        formData.append('app_id', this.appId);
        formData.append('csrf_token', this.csrfToken);
        formData.append('file', file);

        try {
            const response = await fetch('api/handle-application-message.php', {
                method: 'POST',
                body: formData
            });

            const data = await response.json();

            if (data.success) {
                return {
                    success: true,
                    fileId: data.file_id,
                    fileName: data.file_name,
                    message: 'File uploaded successfully!'
                };
            } else {
                return {
                    success: false,
                    error: data.error || 'Upload failed'
                };
            }
        } catch (error) {
            return {
                success: false,
                error: 'Network error: ' + error.message
            };
        }
    }

    /**
     * Handle file selection from input
     */
    handleFileSelect(inputElement) {
        const files = inputElement.files;
        const fileList = document.getElementById('file_list') || document.createElement('div');

        if (!document.getElementById('file_list')) {
            fileList.id = 'file_list';
            inputElement.parentElement.appendChild(fileList);
        }

        fileList.innerHTML = '';

        for (let i = 0; i < files.length; i++) {
            const file = files[i];
            const validation = this.validateFile(file);

            const fileItem = document.createElement('div');
            fileItem.style.cssText = 'margin: 8px 0; padding: 10px; background: #f0f0f0; border-radius: 4px; display: flex; justify-content: space-between; align-items: center;';

            const fileInfo = document.createElement('span');
            fileInfo.textContent = `📎 ${file.name} (${(file.size / 1024).toFixed(2)}KB)`;

            if (!validation.valid) {
                fileInfo.style.color = 'red';
                fileItem.appendChild(fileInfo);
            } else {
                fileInfo.style.color = 'green';
                fileItem.appendChild(fileInfo);

                const removeBtn = document.createElement('button');
                removeBtn.textContent = '✕ Remove';
                removeBtn.type = 'button';
                removeBtn.style.cssText = 'padding: 5px 10px; background: #dc3545; color: white; border: none; border-radius: 4px; cursor: pointer;';
                removeBtn.onclick = (e) => {
                    e.preventDefault();
                    // Remove from file input
                    const dt = new DataTransfer();
                    const newFiles = Array.from(inputElement.files).filter((f, idx) => idx !== i);
                    newFiles.forEach(f => dt.items.add(f));
                    inputElement.files = dt.files;
                    this.handleFileSelect(inputElement);
                };
                fileItem.appendChild(removeBtn);
            }

            fileList.appendChild(fileItem);
        }
    }

    /**
     * Display uploaded file in message
     */
    displayUploadedFile(fileData) {
        const filePreview = document.createElement('div');
        filePreview.style.cssText = 'margin: 10px 0; padding: 10px; background: #e7f3ff; border-left: 3px solid #007bff; border-radius: 4px;';
        filePreview.innerHTML = `
            <strong>📎 Attachment:</strong> <a href="uploads/application_attachments/${fileData.fileId}" target="_blank" style="color: #007bff; text-decoration: underline;">
                ${fileData.fileName}
            </a>
        `;
        return filePreview;
    }

    /**
     * Create file input for resume during application
     */
    createResumeUploadInput() {
        const container = document.createElement('div');
        container.style.cssText = 'margin: 15px 0; padding: 15px; background: #f8f9fa; border-radius: 8px;';
        container.innerHTML = `
            <h5 style="margin-top: 0;">📄 Upload Resume (Optional)</h5>
            <input type="file" id="resume_file" accept=".pdf,.doc,.docx" style="width: 100%; padding: 10px; border: 2px dashed #007bff; border-radius: 4px;">
            <small style="color: #666; display: block; margin-top: 8px;">
                ✓ PDF, DOC, DOCX only • Max 5MB
            </small>
            <div id="resume_file_list" style="margin-top: 10px;"></div>
        `;
        return container;
    }
}

// Auto-initialize when page loads
document.addEventListener('DOMContentLoaded', function() {
    const appId = document.querySelector('[data-app-id]')?.getAttribute('data-app-id');
    const csrfToken = document.querySelector('[name="csrf_token"]')?.value;

    if (appId && csrfToken) {
        window.fileUploader = new ApplicationFileUploader(appId, csrfToken);

        // Handle file input changes
        const fileInput = document.getElementById('attachment_file');
        if (fileInput) {
            fileInput.addEventListener('change', function() {
                window.fileUploader.handleFileSelect(this);
            });
        }

        // Handle resume file input (during application)
        const resumeInput = document.getElementById('resume_file');
        if (resumeInput) {
            resumeInput.addEventListener('change', function() {
                window.fileUploader.handleFileSelect(this);
            });
        }
    }
});
