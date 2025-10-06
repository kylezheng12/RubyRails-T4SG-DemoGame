class GameStat < ApplicationRecord
  # Game progression constants
  POINTS_PER_LEVEL = 1000
  MAX_LEVEL = 50
  
  def self.current_stats
    find_or_create_by(id: 1) do |stats|
      stats.total_points = 0
      stats.level = 1
      stats.tasks_completed = 0
      stats.streak = 0
    end
  end
  
  def complete_task!(points)
    self.tasks_completed += 1
    self.total_points += points
    self.streak += 1
    
    # Level up logic
    new_level = (total_points / POINTS_PER_LEVEL) + 1
    if new_level > level && new_level <= MAX_LEVEL
      self.level = new_level
    end
    
    save!
    
    # Check for new achievements
    Achievement.check_and_award_achievements!(self)
  end
  
  def fail_task!
    self.streak = 0
    save!
  end
  
  def progress_to_next_level
    return 100 if level >= MAX_LEVEL
    
    current_level_points = (level - 1) * POINTS_PER_LEVEL
    points_in_current_level = total_points - current_level_points
    (points_in_current_level.to_f / POINTS_PER_LEVEL * 100).round(1)
  end
  
  def points_needed_for_next_level
    return 0 if level >= MAX_LEVEL
    
    next_level_points = level * POINTS_PER_LEVEL
    next_level_points - total_points
  end
  
  def title
    case level
    when 1..5 then "Task Novice"
    when 6..10 then "Task Apprentice"
    when 11..20 then "Task Warrior"
    when 21..30 then "Task Master"
    when 31..40 then "Task Legend"
    else "Task God"
    end
  end
  
  def next_title
    case level + 1
    when 6 then "Task Apprentice"
    when 11 then "Task Warrior"
    when 21 then "Task Master"
    when 31 then "Task Legend"
    when 41 then "Task God"
    else "Level #{level + 1}"
    end
  end
end
