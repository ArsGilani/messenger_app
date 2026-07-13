module ApplicationHelper
  def bootstrap_alert_class(key)
    case key
    when 'notice' then 'success'
    when 'alert' then 'danger'
    else 'info'
    end
  end
end