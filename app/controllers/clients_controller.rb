class ClientsController < ApplicationController
  def index
    clients = Client.all
    clients = clients.where("name ILIKE ?", "%#{params[:name]}%") if params[:name]
    clients = clients.where("email ILIKE ?", "%#{params[:email]}%") if params[:email]

    render json: clients
  end
end