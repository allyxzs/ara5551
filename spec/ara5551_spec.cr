require "spec"
require "../src/ara5551"

describe Ara5551 do
  it "identifies itself in three languages" do
    Ara5551.summary("en").should contain("ARA 5551")
    Ara5551.summary("pt").should contain("ARA 5551")
    Ara5551.summary("es").should contain("ARA 5551")
  end

  it "has ideas in EN, PT and ES" do
    Ara5551::IDEAS.size.should eq(4)
    Ara5551::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and RSVPs" do
    Ara5551.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara5551::Task.new("a", true), Ara5551::Task.new("b")]
    Ara5551.tasks_done(tasks).should eq(1)
    guests = [Ara5551::Guest.new("Ana", 1, true), Ara5551::Guest.new("Bob", 2)]
    Ara5551.confirmed_count(guests).should eq(1)
    Ara5551.guests_at_table(guests, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 24)
    Ara5551.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara5551::Moment.new("20:00", "toast"), Ara5551::Moment.new("19:00", "arrival")]
    Ara5551.sorted_moments(moments).first.note.should eq("arrival")
  end

  it "searches ideas and states privacy in three languages" do
    Ara5551.search_ideas("", "en").size.should eq(4)
    Ara5551.privacy_note("en").should contain("device")
    Ara5551.privacy_note("pt").should contain("aparelho")
    Ara5551.privacy_note("es").should contain("dispositivo")
  end
end
