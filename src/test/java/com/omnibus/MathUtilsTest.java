package com.omnibus;

import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.assertEquals;

public class MathUtilsTest {

    @Test
    public void testAddPositiveNumbers() {
        assertEquals(5, MathUtils.add(2, 3), "2 + 3 should be 5");
    }

    @Test
    public void testAddNegativeNumbers() {
        assertEquals(-5, MathUtils.add(-2, -3), "-2 + -3 should be -5");
    }

    @Test
    public void testAddMixedNumbers() {
        assertEquals(1, MathUtils.add(-2, 3), "-2 + 3 should be 1");
        assertEquals(-1, MathUtils.add(2, -3), "2 + -3 should be -1");
    }

    @Test
    public void testAddZero() {
        assertEquals(5, MathUtils.add(5, 0), "5 + 0 should be 5");
        assertEquals(5, MathUtils.add(0, 5), "0 + 5 should be 5");
        assertEquals(0, MathUtils.add(0, 0), "0 + 0 should be 0");
    }

    @Test
    public void testAddIntegerBoundaries() {
        assertEquals(Integer.MAX_VALUE, MathUtils.add(Integer.MAX_VALUE, 0), "MAX_VALUE + 0 should be MAX_VALUE");
        assertEquals(Integer.MIN_VALUE, MathUtils.add(Integer.MIN_VALUE, 0), "MIN_VALUE + 0 should be MIN_VALUE");
        // Overflow behavior in Java is to wrap around, but for simple tests we can just check these.
        assertEquals(-2, MathUtils.add(Integer.MAX_VALUE, Integer.MAX_VALUE), "MAX_VALUE + MAX_VALUE should wrap around to -2");
    }
}
