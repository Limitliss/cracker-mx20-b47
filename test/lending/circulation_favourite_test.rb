require 'minitest/autorun'
require_relative '../../lending/circulation'

class CirculationFavouriteTest < Minitest::Test
  def test_ties_choose_smallest_numeric_id_regardless_of_log_order
    assert_equal [2, 2], Circulation.favourite([10, 2, 10, 2])
    assert_equal [2, 2], Circulation.favourite([2, 10, 2, 10])
    assert_equal [0, 1], Circulation.favourite([7, 0, 3])
  end

  def test_frequency_takes_priority_over_id_without_mutating_log
    log = [2, 10, 10]
    assert_equal [10, 2], Circulation.favourite(log)
    assert_equal [2, 10, 10], log
    assert_nil Circulation.favourite([])
  end
end
