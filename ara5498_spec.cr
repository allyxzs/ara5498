require "spec"
require "../src/ara5498"

describe Ara5498 do
  it "identifies itself in three languages" do
    Ara5498.summary("en").should contain("ARA 5498")
    Ara5498.summary("pt").should contain("ARA 5498")
    Ara5498.summary("es").should contain("ARA 5498")
  end

  it "has ideas in EN, PT and ES" do
    Ara5498::IDEAS.size.should eq(4)
    Ara5498::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and RSVPs" do
    Ara5498.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara5498::Task.new("a", true), Ara5498::Task.new("b")]
    Ara5498.tasks_done(tasks).should eq(1)
    guests = [Ara5498::Guest.new("Ana", 1, true), Ara5498::Guest.new("Bob", 2)]
    Ara5498.confirmed_count(guests).should eq(1)
    Ara5498.guests_at_table(guests, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 24)
    Ara5498.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara5498::Moment.new("20:00", "toast"), Ara5498::Moment.new("19:00", "arrival")]
    Ara5498.sorted_moments(moments).first.note.should eq("arrival")
  end

  it "searches ideas and states privacy in three languages" do
    Ara5498.search_ideas("", "en").size.should eq(4)
    Ara5498.privacy_note("en").should contain("device")
    Ara5498.privacy_note("pt").should contain("aparelho")
    Ara5498.privacy_note("es").should contain("dispositivo")
  end
end
