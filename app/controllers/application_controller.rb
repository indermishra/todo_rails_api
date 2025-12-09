class ApplicationController < ActionController::API
	before_action :authenticate_user!

	private

	def encode_token(payload)
		secret = Rails.application.secret_key_base || ENV['JWT_SECRET']
		JWT.encode(payload, secret)
	end

	def decode_token(token)
		secret = Rails.application.secret_key_base || ENV['JWT_SECRET']
		JWT.decode(token, secret, true, algorithm: 'HS256')[0]
	rescue JWT::DecodeError
		nil
	end

	def authenticate_user!
		header = request.headers['Authorization']
		token = header&.split(' ')&.last
		payload = decode_token(token) if token
		@current_user = User.find_by(id: payload['user_id']) if payload
		render json: { error: 'Unauthorized' }, status: :unauthorized unless @current_user
	end

	def current_user
		@current_user
	end
end
