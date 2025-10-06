class TasksController < ApplicationController
  before_action :set_task, only: [:show, :edit, :update, :destroy, :toggle]

  def index
    @tasks = Task.all.order(created_at: :desc)
    @completed_count = Task.completed.count
    @pending_count = Task.pending.count
    @game_stats = GameStat.current_stats
    @total_points = Task.completed.sum(&:points_value)
    @achievements = Achievement.all.order(created_at: :desc)
  end

  def show
  end

  def new
    @task = Task.new
  end

  def create
    @task = Task.new(task_params)
    
    if @task.save
      redirect_to @task, notice: 'Task was successfully created.'
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @task.update(task_params)
      redirect_to @task, notice: 'Task was successfully updated.'
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @task.destroy
    redirect_to tasks_url, notice: 'Task was successfully deleted.'
  end

  def toggle
    was_completed = @task.completed?
    @task.toggle!
    
    if @task.completed? && !was_completed
      # Task was just completed - award points
      points = @task.points_value
      @game_stats = GameStat.current_stats
      old_level = @game_stats.level
      @game_stats.complete_task!(points)
      
      level_up = @game_stats.level > old_level
      redirect_to tasks_path, notice: "🎉 Task completed! +#{points} points!#{level_up ? ' LEVEL UP!' : ''}"
    elsif !@task.completed? && was_completed
      # Task was uncompleted - remove points
      @game_stats = GameStat.current_stats
      @game_stats.fail_task!
      
      redirect_to tasks_path, notice: "Task marked as pending. Streak reset!"
    else
      redirect_to tasks_path, notice: "Task marked as #{@task.completed? ? 'completed' : 'pending'}."
    end
  end

  private

  def set_task
    @task = Task.find(params[:id])
  end

  def task_params
    params.require(:task).permit(:title, :description, :completed)
  end
end