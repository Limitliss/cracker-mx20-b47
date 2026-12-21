require 'minitest/autorun'
require_relative '../../lending/circulation'

class CirculationRepeatBorrowersTest < Minitest::Test
  def test_includes_exactly_two_loans_and_sorts_unique_borrowers
    log = [9, 3, 9, 5, 3, 9, 1, 1]
    original = log.dup
    assert_equal [1, 3, 9], Circulation.repeat_borrowers(log)
    assert_equal original, log
  end

  def test_excludes_single_loans_and_handles_empty_log
    assert_equal [], Circulation.repeat_borrowers([3, 1, 2])
    assert_equal [], Circulation.repeat_borrowers([])
    assert_equal [0], Circulation.repeat_borrowers([0, 0])
  end
end
