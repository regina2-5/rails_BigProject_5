class CommentsController < ApplicationController

  before_action :require_login
  before_action :set_gossip

  def create
    @comment = Comment.new(comment_params)
    @comment.gossip = @gossip
    @comment.user = current_user

    if @comment.save
      flash[:success] = "Commentaire ajouté !"
    else
      flash[:danger] = "Impossible d'ajouter le commentaire."
    end

    redirect_to gossip_path(@gossip)
  end

  def edit
    @comment = Comment.find(params[:id])
  end

  def update
    @comment = Comment.find(params[:id])

    if @comment.update(comment_params)
      flash[:success] = "Commentaire modifié !"
      redirect_to gossip_path(@gossip)
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @comment = Comment.find(params[:id])
    @comment.destroy
    flash[:success] = "Commentaire supprimé !"
    redirect_to gossip_path(@gossip)
  end

  private

  def set_gossip
    @gossip = Gossip.find(params[:gossip_id])
  end

  def comment_params
    params.require(:comment).permit(:content)
  end

end
