# app/controllers/polls_controller.rb
class PollsController < ApplicationController
  def index
    @polls = Poll.all
  end

  def show
    @poll = Poll.find(params[:id])
  end

  def new
    @poll = Poll.new
    3.times { @poll.options.build }
  end

  def create
    @poll = Poll.new(poll_params)
    if @poll.save
      redirect_to @poll
    else
      render :new
    end
  end

  def vote
    @poll = Poll.find(params[:id])
    option = @poll.options.find(params[:option_id])
    option.increment!(:votes)
    redirect_to @poll
  end

  private

  def poll_params
    params.require(:poll).permit(:question, options_attributes: [:name, :votes])
  end
end