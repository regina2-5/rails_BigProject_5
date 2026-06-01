class LikesController < ApplicationController

  before_action :require_login

  def create
    @gossip = Gossip.find(params[:gossip_id])
    @gossip.likes.create(user: current_user)
    redirect_back fallback_location: root_path
  end

  def destroy
    @gossip = Gossip.find(params[:gossip_id])
    like = @gossip.likes.find_by(user: current_user)
    like&.destroy
    redirect_back fallback_location: root_path
  end

end
