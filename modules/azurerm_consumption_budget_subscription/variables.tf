variable "budgets" {
  description = "Subscription budgets config."
  type = map(object({
    name            = string
    subscription_id = string
    amount          = number
    time_grain      = string
    start_date      = string
    end_date        = string
    category        = string

    notifications = map(object({
      enabled        = bool
      operator       = string
      threshold      = number
      contact_emails = list(string)
    }))
  }))
}