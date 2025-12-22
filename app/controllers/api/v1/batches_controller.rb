class Api::V1::BatchesController < ActionController::API
  def index
    render json: Batch.all
  end
end