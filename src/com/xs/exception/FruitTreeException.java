package com.xs.exception;

public class FruitTreeException extends RuntimeException{
    public FruitTreeException() {
        super();
    }

    public FruitTreeException(String message) {
        super(message);
    }

    public FruitTreeException(String message, Throwable cause) {
        super(message, cause);
    }

    public FruitTreeException(Throwable cause) {
        super(cause);
    }
}
