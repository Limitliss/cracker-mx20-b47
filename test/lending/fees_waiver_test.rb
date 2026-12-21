require 'minitest/autorun'
require_relative '../../lending/fees'

class FeesWaiverTest < Minitest::Test
  def test_zero_charges_do_not_prevent_waiving_smallest_positive_charge
    charges = [0, 30, 10, 10].freeze
    assert_equal 40, Fees.waiver(charges)
    assert_equal [0, 30, 10, 10], charges
  end

  def test_no_positive_charges
    assert_equal 0, Fees.waiver([])
    assert_equal 0, Fees.waiver([0, 0])
  end

  def test_only_one_smallest_positive_charge_is_waived
    assert_equal 40, Fees.waiver([30, 10, 10])
    assert_equal 0, Fees.waiver([10])
  end
end
