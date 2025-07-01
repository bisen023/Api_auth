class ProjectsController < ApplicationController
  before_action :require_authentication

  # GET /projects
  def index
    @projects = Current.user.projects

    render json: @projects
  end

  # GET /projects/1
  def show
    @project =  Current.user.projects.find(params[:id])
    render json: @project
  end

  # POST /projects
  def create
    @project = Current.user.projects.new(project_params)

    if @project.save
      render json: @project, status: :created, location: @project
    else
      render json: @project.errors, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /projects/1
  def update
    @project =  Current.user.projects.find(params[:id])
    if @project.update(project_params)
      render json: @project
    else
      render json: @project.errors, status: :unprocessable_entity
    end
  end

  # DELETE /projects/1
  def destroy
    @project =  Current.user.projects.find(params[:id])
    @project.destroy!
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_project
      @project = Current.user.projects.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def project_params
      params.expect(project: [ :title, :description, :user_id ])
    end
end
