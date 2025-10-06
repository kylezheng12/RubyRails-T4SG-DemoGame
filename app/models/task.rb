class Task < ApplicationRecord
  validates :title, presence: true
  validates :description, presence: true
  
  scope :completed, -> { where(completed: true) }
  scope :pending, -> { where(completed: false) }
  
  # Game mechanics
  POINTS_PER_TASK = 100
  BONUS_POINTS = 50 # Bonus for completing multiple tasks
  
  def toggle!
    update!(completed: !completed)
  end
  
  def points_value
    return 0 unless completed?
    
    # Base points + bonus based on difficulty (title length as proxy)
    base_points = POINTS_PER_TASK
    difficulty_bonus = [title.length * 2, 50].min
    base_points + difficulty_bonus
  end
  
  def difficulty_level
    case title.length
    when 0..20 then "Easy"
    when 21..40 then "Medium" 
    when 41..60 then "Hard"
    else "Expert"
    end
  end
  
  def difficulty_color
    case difficulty_level
    when "Easy" then "green"
    when "Medium" then "yellow"
    when "Hard" then "orange"
    when "Expert" then "red"
    end
  end
end
