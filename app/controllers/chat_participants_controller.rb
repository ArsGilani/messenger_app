class ChatParticipantsController < ApplicationController
  before_action :set_chat_participant, only: %i[ show edit update destroy ]

  # GET /chat_participants or /chat_participants.json
  def index
    @chat_participants = ChatParticipant.all
  end

  # GET /chat_participants/1 or /chat_participants/1.json
  def show
  end

  # GET /chat_participants/new
  def new
    @chat_participant = ChatParticipant.new
  end

  # GET /chat_participants/1/edit
  def edit
  end

  # POST /chat_participants or /chat_participants.json
  def create
    @chat_participant = ChatParticipant.new(chat_participant_params)

    respond_to do |format|
      if @chat_participant.save
        format.html { redirect_to @chat_participant, notice: "Chat participant was successfully created." }
        format.json { render :show, status: :created, location: @chat_participant }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @chat_participant.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /chat_participants/1 or /chat_participants/1.json
  def update
    respond_to do |format|
      if @chat_participant.update(chat_participant_params)
        format.html { redirect_to @chat_participant, notice: "Chat participant was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @chat_participant }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @chat_participant.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /chat_participants/1 or /chat_participants/1.json
  def destroy
    @chat_participant.destroy!

    respond_to do |format|
      format.html { redirect_to chat_participants_path, notice: "Chat participant was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_chat_participant
      @chat_participant = ChatParticipant.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def chat_participant_params
      params.expect(chat_participant: [ :chat_id, :user_id ])
    end
end
