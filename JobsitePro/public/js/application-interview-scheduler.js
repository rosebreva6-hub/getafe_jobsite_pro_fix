/**
 * Interview Scheduling Module
 * Handles scheduling, editing, and canceling interviews
 */

class InterviewScheduler {
    constructor(appId, userType, csrfToken) {
        this.appId = appId;
        this.userType = userType; // 'employer' or 'jobseeker'
        this.csrfToken = csrfToken;
    }

    /**
     * Create interview scheduling form (Employer Only)
     */
    createScheduleInterviewForm() {
        if (this.userType !== 'employer') {
            return '';
        }

        const form = document.createElement('div');
        form.style.cssText = 'background: #f0f7ff; padding: 20px; border: 2px solid #007bff; border-radius: 8px; margin: 20px 0;';
        form.id = 'interview_schedule_form';

        form.innerHTML = `
            <h4 style="margin-top: 0; color: #007bff;">📅 Schedule Interview</h4>

            <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 15px; margin-bottom: 15px;">
                <div>
                    <label for="interview_date" style="display: block; font-weight: bold; margin-bottom: 5px;">
                        Interview Date & Time *
                    </label>
                    <input type="datetime-local" id="interview_date" name="interview_date" required 
                           style="width: 100%; padding: 10px; border: 2px solid #ddd; border-radius: 4px; font-size: 14px;">
                    <small style="color: #666; display: block; margin-top: 5px;">📍 Tip: Set at least 24 hours in advance</small>
                </div>

                <div>
                    <label for="interview_location" style="display: block; font-weight: bold; margin-bottom: 5px;">
                        Location/Meeting Link *
                    </label>
                    <input type="text" id="interview_location" name="interview_location" required 
                           placeholder="e.g., Office Room 201 or https://zoom.us/..."
                           style="width: 100%; padding: 10px; border: 2px solid #ddd; border-radius: 4px; font-size: 14px;">
                    <small style="color: #666; display: block; margin-top: 5px;">🔗 Office address or video link</small>
                </div>
            </div>

            <div style="margin-bottom: 15px;">
                <label for="interview_message" style="display: block; font-weight: bold; margin-bottom: 5px;">
                    Message to Candidate (Optional)
                </label>
                <textarea id="interview_message" name="interview_message" rows="3"
                          placeholder="e.g., 'Looking forward to meeting you! Please come 5 minutes early. Here's what to prepare...'"
                          style="width: 100%; padding: 10px; border: 2px solid #ddd; border-radius: 4px; font-size: 14px; font-family: inherit;"></textarea>
            </div>

            <div style="display: flex; gap: 10px;">
                <button type="button" class="interview-schedule-btn" style="background: #28a745; color: white; padding: 10px 20px; border: none; border-radius: 4px; cursor: pointer; font-weight: bold;">
                    ✓ Schedule & Send Email
                </button>
                <button type="button" class="interview-cancel-btn" style="background: #6c757d; color: white; padding: 10px 20px; border: none; border-radius: 4px; cursor: pointer;">
                    Cancel
                </button>
            </div>
        `;

        // Add event listeners
        form.querySelector('.interview-schedule-btn').addEventListener('click', () => this.scheduleInterview());
        form.querySelector('.interview-cancel-btn').addEventListener('click', () => form.style.display = 'none');

        return form;
    }

    /**
     * Display scheduled interview details
     */
    createInterviewDisplay(interview) {
        const display = document.createElement('div');
        display.style.cssText = 'background: #d4edda; padding: 15px; border-left: 4px solid #28a745; border-radius: 8px; margin: 20px 0;';

        const interviewDate = new Date(interview.interview_scheduled_date);
        const options = { weekday: 'long', year: 'numeric', month: 'long', day: 'numeric', hour: '2-digit', minute: '2-digit' };
        const formattedDate = interviewDate.toLocaleDateString('en-US', options);

        display.innerHTML = `
            <div style="display: flex; justify-content: space-between; align-items: start;">
                <div>
                    <h4 style="margin-top: 0; color: #155724;">✓ Interview Scheduled</h4>
                    <p style="margin: 8px 0;"><strong>📅 Date & Time:</strong> ${formattedDate}</p>
                    <p style="margin: 8px 0;"><strong>📍 Location:</strong> 
                        ${interview.interview_location.includes('http') 
                            ? `<a href="${interview.interview_location}" target="_blank" style="color: #0056b3; text-decoration: underline;">Join Video Call</a>` 
                            : interview.interview_location
                        }
                    </p>
                </div>
                ${this.userType === 'employer' ? `
                    <div>
                        <button type="button" class="interview-edit-btn" style="background: #007bff; color: white; padding: 8px 15px; border: none; border-radius: 4px; cursor: pointer; margin-bottom: 5px; display: block;">
                            ✎ Edit
                        </button>
                        <button type="button" class="interview-cancel-btn" style="background: #dc3545; color: white; padding: 8px 15px; border: none; border-radius: 4px; cursor: pointer; display: block;">
                            ✕ Cancel
                        </button>
                    </div>
                ` : ''}
            </div>
        `;

        return display;
    }

    /**
     * Send interview to server
     */
    async scheduleInterview() {
        const date = document.getElementById('interview_date')?.value;
        const location = document.getElementById('interview_location')?.value;
        const message = document.getElementById('interview_message')?.value || '';

        if (!date || !location) {
            alert('Please fill in all required fields');
            return;
        }

        const formData = new FormData();
        formData.append('action', 'schedule_interview');
        formData.append('app_id', this.appId);
        formData.append('csrf_token', this.csrfToken);
        formData.append('interview_date', date);
        formData.append('interview_location', location);
        formData.append('interview_message', message);

        try {
            const response = await fetch('api/handle-application-message.php', {
                method: 'POST',
                body: formData
            });

            const data = await response.json();

            if (data.success) {
                alert('✓ Interview scheduled! Email sent to candidate.');
                location.reload();
            } else {
                alert('Error: ' + (data.error || 'Failed to schedule interview'));
            }
        } catch (error) {
            alert('Network error: ' + error.message);
        }
    }

    /**
     * Cancel interview
     */
    async cancelInterview() {
        if (!confirm('Are you sure you want to cancel the interview? An email will be sent to the candidate.')) {
            return;
        }

        const formData = new FormData();
        formData.append('action', 'cancel_interview');
        formData.append('app_id', this.appId);
        formData.append('csrf_token', this.csrfToken);

        try {
            const response = await fetch('api/handle-application-message.php', {
                method: 'POST',
                body: formData
            });

            const data = await response.json();

            if (data.success) {
                alert('✓ Interview cancelled. Email sent to candidate.');
                location.reload();
            } else {
                alert('Error: ' + (data.error || 'Failed to cancel interview'));
            }
        } catch (error) {
            alert('Network error: ' + error.message);
        }
    }

    /**
     * Format date for display
     */
    formatDate(dateString) {
        const date = new Date(dateString);
        return date.toLocaleDateString('en-US', {
            weekday: 'long',
            year: 'numeric',
            month: 'long',
            day: 'numeric',
            hour: '2-digit',
            minute: '2-digit'
        });
    }
}

// Auto-initialize when page loads
document.addEventListener('DOMContentLoaded', function() {
    const appId = document.querySelector('[data-app-id]')?.getAttribute('data-app-id');
    const userType = document.querySelector('[data-user-type]')?.getAttribute('data-user-type');
    const csrfToken = document.querySelector('[name="csrf_token"]')?.value;

    if (appId && userType && csrfToken) {
        window.interviewScheduler = new InterviewScheduler(appId, userType, csrfToken);
    }
});
