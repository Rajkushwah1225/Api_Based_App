class Api::V1::TasksController < ApplicationController
    before_action :set_task, only: %i[show update destroy]

    rescue_from ActiveRecord::RecordInvalid, with: :render_unprocessable

    # GET /tasks/:id
    def show
        render json: @task
    end

    # POST /tasks
    def create
        task = Task.create!(task_params)
        render json: task, status: :created
    end

    # PUT /tasks/:id
    def update
        @task.update!(task_params)
        render json: @task
    end

    # DELETE /tasks/:id
    def destroy
        @task.destroy
        head :no_content
    end

    private

    def set_task
        @task = Task.find_by(id: params[:id])
        render json:({ error: 'Task not found' }), status: :not_found unless @task
    end

    def task_params
        params.require(:task).permit(:title, :description, :completed)
    end

    def render_unprocessable(exception)
        record = exception.record
        render json: { errors: record.errors.full_messages }, status: :unprocessable_entity
    end
end
