class AttendanceMailer < ApplicationMailer
  default from: 'no-reply@eventbrite-like.fr'

  def attendance_email(attendance)
    @attendance = attendance
    @user = attendance.user
    @event = attendance.event
    @admin = @event.admin
    
    mail(to: @admin.email, subject: "Nouveau participant à votre événement!")
  end
end