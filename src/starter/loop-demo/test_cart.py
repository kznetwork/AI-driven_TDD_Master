import unittest

from cart import cart_total


class CartTotalTests(unittest.TestCase):
  def test_empty_cart_costs_zero_for_regular_customer(self):
    self.assertEqual(cart_total([], is_vip=False), 0)
