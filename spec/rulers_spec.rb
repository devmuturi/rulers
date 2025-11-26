# frozen_string_literal: true
require_relative "../lib/rulers"
require_relative "../lib/rulers/version"

RSpec.describe Rulers do
  let(:app) { Rulers::Application.new }

  it "has a version number" do
    expect(Rulers::VERSION).not_to be nil
  end

  it "returns a 200 status code" do
    response = app.call({})      # call returns [status, headers, body]
    status, headers, body = response  # unpack the array
    expect(status).to eq(200)
  end

  it "sets Content-Type to text/html" do
    response = app.call({})
    status, headers, body = response
    expect(headers["Content-Type"]).to eq("text/html")
  end

  it "returns the correct body content" do
    response = app.call({})
    status, headers, body = response
    expect(body).to eq(["Hello from Ruby on Rulers!"])
  end
end
