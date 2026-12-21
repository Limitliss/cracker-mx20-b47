require 'minitest/autorun'
require_relative '../../lending/loans'

class LoansDeskDayTest < Minitest::Test
  def test_weekend_days_advance_to_monday
    assert_equal 7, Loans.desk_day(5)
    assert_equal 7, Loans.desk_day(6)
    assert_equal 14, Loans.desk_day(12)
    assert_equal 14, Loans.desk_day(13)
  end

  def test_weekdays_remain_unchanged
    [0, 1, 2, 3, 4, 7, 11, 14].each do |day|
      assert_equal day, Loans.desk_day(day)
    end
  end
end
