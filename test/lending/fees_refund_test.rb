require 'minitest/autorun'
require_relative '../../lending/fees'

class FeesRefundTest < Minitest::Test
  def test_prorates_before_rounding
    assert_equal 67, Fees.refund(100, 2, 3)
    assert_equal 33, Fees.refund(100, 1, 3)
  end

  def test_rounds_exact_halves_up
    assert_equal 1, Fees.refund(1, 1, 2)
    assert_equal 2, Fees.refund(3, 1, 2)
  end

  def test_zero_and_full_unused_terms
    assert_equal 0, Fees.refund(100, 0, 3)
    assert_equal 100, Fees.refund(100, 3, 3)
    assert_equal 0, Fees.refund(0, 2, 3)
  end

  def test_large_amounts_retain_integer_precision
    assert_equal 9_007_199_254_740_993, Fees.refund(18_014_398_509_481_985, 1, 2)
  end
end
