class CheckoutController < ApplicationController
  before_action :authenticate_user!

  def create
    # In a real app, you'd pass a price_id or product_id from params
    # For demo, we'll use a hardcoded amount or a test price ID if available
    # Here we create a one-time payment session

    session = Stripe::Checkout::Session.create({
      payment_method_types: [ "card" ],
      line_items: [ {
        price_data: {
          currency: "usd",
          product_data: {
            name: "ACE-DHH Membership Dues"
          },
          unit_amount: 5000 # $50.00
        },
        quantity: 1
      } ],
      mode: "payment",
      success_url: checkout_success_url + "?session_id={CHECKOUT_SESSION_ID}",
      cancel_url: checkout_cancel_url
    })

    redirect_to session.url, allow_other_host: true
  end

  def success
    @session = Stripe::Checkout::Session.retrieve(params[:session_id])
    @payment_intent = Stripe::PaymentIntent.retrieve(@session.payment_intent)
  end

  def cancel
  end
end
