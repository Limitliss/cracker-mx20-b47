require 'minitest/autorun'
require_relative '../../lending/loans'

class LoansExtendDueTest < Minitest::Test
  def test_overdue_renewal_starts_after_today
    assert_equal 27, Loans.extend_due(20, 10, 7)
    assert_equal 21, Loans.extend_due(20, 10, 1)
  end

  def test_current_renewal_starts_after_previous_due_date
    assert_equal 27, Loans.extend_due(10, 20, 7)
    assert_equal 27, Loans.extend_due(20, 20, 7)
  end
end
