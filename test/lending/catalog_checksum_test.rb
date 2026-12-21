require 'minitest/autorun'
require_relative '../../lending/catalog'

class CatalogChecksumTest < Minitest::Test
  def test_valid_isbn_uses_weights_starting_with_one
    assert Catalog.checksum?('9780306406157')
    assert Catalog.checksum?('9780140328721')
  end

  def test_rejects_check_digit_that_only_matches_reversed_weights
    refute Catalog.checksum?('9780306406159')
  end

  def test_only_the_correct_check_digit_is_accepted
    prefix = '978030640615'
    assert_equal [7], (0..9).select { |digit| Catalog.checksum?(prefix + digit.to_s) }
  end
end
