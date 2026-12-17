package com.thiago.ledger.account;

import java.time.Instant;

public record AccountResponse(
        Long id,
        String ownerName,
        String currency,
        Instant createdAt
) {
    public static AccountResponse from(Account account) {
        return new AccountResponse(
                account.getId(),
                account.getOwnerName(),
                account.getCurrency(),
                account.getCreatedAt()
        );

    }
}
