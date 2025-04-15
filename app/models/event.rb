class Event < ApplicationRecord
  belongs_to :admin, class_name: "User"
  has_many :attendances
  has_many :users, through: :attendances

  validates :start_date, presence: true
  validate :start_date_cannot_be_in_past

  validates :duration, presence: true,
            numericality: { greater_than: 0 }
  validate :duration_must_be_multiple_of_five

  validates :title, presence: true,
            length: { in: 5..140 }

  validates :description, presence: true,
            length: { in: 20..1000 }

  validates :price, presence: true,
            numericality: { greater_than_or_equal_to: 1, less_than_or_equal_to: 1000 }

  validates :location, presence: true

  # 👇 Les méthodes privées en bas
  private

  def start_date_cannot_be_in_past
    if start_date.present? && start_date < DateTime.now
      errors.add(:start_date, "ne peut pas être dans le passé")
    end
  end

  def duration_must_be_multiple_of_five
    if duration.present? && duration % 5 != 0
      errors.add(:duration, "doit être un multiple de 5")
    end
  end

  def end_date
    start_date + duration.minutes
  end
end

