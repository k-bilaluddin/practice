class ApplicationController < ActionController::API
  before_action :set_locale

  private 

  def set_locale
      loc = params[:locale].presence
      if loc && !%w[en es].include?(loc)
          render json: {error: 'invalid locale'}, status: :unprocessable_entity and return
      end
      I18n.locale = loc || :en
  end

  def require_param!(key)
    val = params[key]
    return val if val.present?
    render json: {error: "#{key} is required"}, status: :unprocessable_entity and return
  end

  def integer!(val, key)
    Integer(val)
  rescue ArgumentError, TypeError
    render json:{error: "#{key} must be an integer"}, status: :unprocessable_entity and return
  end

end
