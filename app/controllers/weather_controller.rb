class WeatherController < ApplicationController
    def temperature
        raw = require_param!(:degrees)
        return if performed?

        deg = integer!(raw, :degrees)
        return if performed?

        key = deg < 0 ? 'weather.temperature.below_zero' : 'weather.temperature.default'
        render json: {description: I18n.t(key, degrees: deg.abs)}
    end

end
