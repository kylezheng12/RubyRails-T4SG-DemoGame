class Achievement < ApplicationRecord
  # Achievement types
  ACHIEVEMENTS = {
    'first_quest' => {
      name: 'First Steps',
      description: 'Complete your first quest',
      icon: '🎯',
      points_threshold: 1
    },
    'quest_master' => {
      name: 'Quest Master',
      description: 'Complete 10 quests',
      icon: '🏆',
      points_threshold: 10
    },
    'streak_keeper' => {
      name: 'Streak Keeper',
      description: 'Maintain a 5-quest streak',
      icon: '🔥',
      points_threshold: 5
    },
    'point_collector' => {
      name: 'Point Collector',
      description: 'Earn 1000 points',
      icon: '💎',
      points_threshold: 1000
    },
    'level_up' => {
      name: 'Level Up!',
      description: 'Reach level 5',
      icon: '⭐',
      points_threshold: 5000
    }
  }.freeze

  validates :name, presence: true
  validates :description, presence: true
  validates :icon, presence: true

  def self.check_and_award_achievements!(game_stats)
    achievements = []
    
    ACHIEVEMENTS.each do |key, achievement_data|
      next if Achievement.exists?(name: achievement_data[:name])
      
      case key
      when 'first_quest'
        if game_stats.tasks_completed >= 1
          achievements << create_achievement(achievement_data)
        end
      when 'quest_master'
        if game_stats.tasks_completed >= 10
          achievements << create_achievement(achievement_data)
        end
      when 'streak_keeper'
        if game_stats.streak >= 5
          achievements << create_achievement(achievement_data)
        end
      when 'point_collector'
        if game_stats.total_points >= 1000
          achievements << create_achievement(achievement_data)
        end
      when 'level_up'
        if game_stats.level >= 5
          achievements << create_achievement(achievement_data)
        end
      end
    end
    
    achievements
  end

  private

  def self.create_achievement(achievement_data)
    Achievement.create!(
      name: achievement_data[:name],
      description: achievement_data[:description],
      icon: achievement_data[:icon]
    )
  end
end
