Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798487780;
	b=zqERnzW0UI52CgGlVWMZkw+XV4Qh+nL9EMiZbqKYu5aX+LFXdHKeMTxB6Io5Jawvgk7d
	 jqAtvFCWAbjMJoVEgpRGCClspbs3QEFaiAzEexJfvmTumhiUWd6Zjhq5ukzqXIU8XkMbo
	 FK4pKMvlLWZ+loD09tg3B8xsz8gulYgRVANBP848g4GqbvxiUO1okY4jApnSWmAgzmvmL
	 b2GT2jCMO3Jbu5AaIV5Wwo6E/4EAhez0RPc6CGMX/5PiXCKLLRzJn7quHvmZJJIuV8ljk
	 408B/l8kD1X8tHjFIRy/+rEvcjIOe/v+Z8U/5kec7CCQREZ6xEva4TXS87MZQkmX7kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798487780;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=hH2wfbDHoaIeNj1vG7wDZEPqxMwRly2vxtSbk2iq7aU=;
	b=v03q+Ph1hYENmnI1CYqsLcgnEfZH0Jtz8tWY0CH4byrrHwMXE8g3qtTn/VmQIesVOmc5
	 Y135ZjX0NJJWkK6rwwBbkb7x4F2eIOx/hJGNBg6noB1LDb5IzYMIauCwrh+09vlbUBg6U
	 9Ou9Iu17FVrw334bc3MVNkw6sqdM/BpkukqBPBO3EXNq+T2/7AQ+zy9Om8vqxXuSndbtg
	 gJ21/PDDlbMh7kvnmwU8qfUBhgdUC0XoSz8yypYe4YwOTrytIKV2TTB6gDGp34AmdmXgy
	 2YkazxTt2BaAyQu/gYuPP+r60g6jVgAkWYvqWkL4GK/+3pFPfGNUBpRXM9gnbhjKl9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=K19l0Fc3;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19EDA606A31F
	for <ksummit@lists.linux.dev>; Mon, 28 Dec 2026 19:56:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19EDA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=K19l0Fc3
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6ceed5105cbso6781166a12.1
        for <ksummit@lists.linux.dev>; Mon, 28 Dec 2026 11:56:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1798487777; x=1799092577; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hH2wfbDHoaIeNj1vG7wDZEPqxMwRly2vxtSbk2iq7aU=;
        b=K19l0Fc3VMt2+LbTGn9QQEVPMai0TJG2u67wQlcP4kKHsUMjaxMB+VM0KDFovldTUW
         r4xH4Q413fkGIOrAjEvmFeh9g0Gd29dBB/ZJshfQ5X36nM1mmVnYp5wK5thblk8cFE99
         cXjCfuYJrPWh3ibiojD5Qj6Dv5fA/7nBbi8nI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798487777; x=1799092577;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hH2wfbDHoaIeNj1vG7wDZEPqxMwRly2vxtSbk2iq7aU=;
        b=LBmhUaL8uO1I/SpaFrHUGpoaBunCLlwH/hdfn4LZlgwVLv5rJnkPXg0iyeDO84DLhr
         0CcQm+x5V9os3CoQ6MXu6eEhpG5XKcAuMy+q4po2bqoG2u4LRNTSzslU0zh9WaqFVRzf
         M9TC9RYObbh40VzEuunjr7eJkAWVUtVM4AamQQ0X33cUfkZRLfZGZFyqMWfCFD1ssoYN
         zYAo0UE5rfJ22Y5CiOfjJ/qtxdVFTu5EyU7d+SQ6iClAygH/CHR1Oth0Pf4ZdM9KGdOA
         1SqslsG7u+JzaI4N8Ftb8N+19/2kQTutwNPBQQCf8UioAtfBmU/Mw89DZqsn7MCYBJVS
         g/lg==
X-Gm-Message-State: AB4q+uEmKZ6m5hgso7HOsZL4DP+JdtA9n2/3c3B8up9SVpsmVToxJPHR
	4tzHQNRTZaNDQ/QGfp0G49ZzUcYjPNeLBlHjYh2/b0wgqvgAW5lQi8T/sJzeXzQpySl26RqMu5V
	6AfvIipo=
X-Gm-Gg: AZFdTZfkwpABRCRbs7AFDPT8lDzG5eDSttpvnwShxSaoSpAwoNfDDubNmYMhX6N03mA
	DfWrzHoEm0RXGn4jtmm42wK+duvdYb0OU1pMNlwNL8mIRMZ65e0H8UouXVqJaA5zMi+f9xtIOcp
	mWE8i+GQWmi2Y932v0p9B8H0GrNMfK3Q3pdzfdI7GWZNpZK6CekR+3KhwMQJ7410RiMd//rRyEv
	99ctpHzJE3cexTBirvDhCXWo1MXYQCvjsuvp7usMaaMEMgTwaColNo9CiBGCXNIghlkPecnFiKU
	zrv/zZj/uoL+5+SGVeQF4CI03fHPRnhx95myPKt2C5b88R7mffJazQT6kpt6NE4n9ammxtho3HY
	FAz8y1TpX7GIbDU9gMDsKReK+qaDLEhQEt+9aJLWUSGw+qoZbLV8eQ0d672+kQD6CAWIZs0viJu
	4k18s7oKJHFlqza+p+UDZ4EPYY+X3o8VE8ZFBmB5lVVqJ5je6jwswExLbqsFnEaIa582f5r4lV9
	sqeX0BjHUbcqg9GYpeyOZHEsavWxwihKVwwnnWrlEfShaOrnB0RCNmEw69tl7nDR/L2ml2rHnFM
	qK4g6Y19T/6Hxsd7TVGTYCeCHhj1S4SMIl4+g805BkY3zuZWj9gLiBTAGxTRc1U/mdahi8HHNOj
	uLmie2H92azEP8sR9pZXHEKLSufZJw+L9TQ0/Iwuo3BMPnw==
X-Received: by 2002:a05:6402:1d4e:b0:6c7:eda7:5443 with SMTP id 4fb4d7f45d1cf-6d300086dc5mr11091665a12.21.1798487777316;
        Mon, 28 Dec 2026 11:56:17 -0800 (PST)
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com. [209.85.208.42])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6dc638c7115sm1608414a12.11.2026.12.28.11.56.16
        for <ksummit@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 11:56:16 -0800 (PST)
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so7044382a12.3
        for <ksummit@lists.linux.dev>; Mon, 28 Dec 2026 11:56:16 -0800 (PST)
X-Received: by 2002:a05:6402:1e88:b0:6d1:98ef:50f0 with SMTP id
 4fb4d7f45d1cf-6d300d11283mr9424376a12.36.1798487776746; Mon, 28 Dec 2026
 11:56:16 -0800 (PST)
X-Mailing-List: ksummit@lists.linux.dev
List-Id: <ksummit.lists.linux.dev>
List-Post: <mailto:ksummit@lists.linux.dev>
List-Help: <mailto:ksummit+help@lists.linux.dev>
List-Subscribe: <mailto:ksummit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ksummit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ksummit+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <87jykt5gxw.fsf@trenco.lwn.net>
In-Reply-To: <87jykt5gxw.fsf@trenco.lwn.net>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Mon, 28 Dec 2026 11:56:00 -0800
X-Gmail-Original-Message-ID: <CAHk-=whitYciZP__acsGft4ofZQQYQuSzt=MVwVHZgEtwwNqEA@mail.gmail.com>
X-Gm-Features: Aa3M54qwRd_Nnz8Mcvs5h3rh7iiVQGKK-OFaJyW5qLYVsPhF6EuwVnxfBL6_65o
Message-ID: <CAHk-=whitYciZP__acsGft4ofZQQYQuSzt=MVwVHZgEtwwNqEA@mail.gmail.com>
Subject: Re: Acceptance criteria for documentation translations
To: Jonathan Corbet <corbet@lwn.net>
Cc: ksummit@lists.linux.dev, linux-doc@vger.kernel.org, 
	Konstantin Ryabitsev <mricon@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Mon, 28 Dec 2026 at 11:44, Jonathan Corbet <corbet@lwn.net> wrote:
>
> Whether these new translations should be accepted, though, is not
> entirely obvious to me.  A translation effort that brings together a
> community that works to create high-quality documents using consistent
> terminology in the target language brings value to the kernel.  Somebody
> who just uses an LLM to crank out a bunch of text in a different
> language brings little that cannot be had by anybody with a web browser
> now.  That kind of translation just seems like a way to fill
> Documentation/ with low-quality text that quickly goes obsolete.

Yes. I think in the current situation, we could actually go further -
it would actually be a lot better to set up some kind of "automated
translation" tree instead of having _any_ translations in the kernel
and have it also exposed.

I'm not suggesting everybody would translate into their own language
on their own - even though google will typically do it for you -
because obviously that would be very wasteful and not everybody would
have the resources to do a good translation anyway, but it feels
actively silly to have multiple translations in the kernel sources at
all given how good machine translation has become.

Adding Konstantin because docs.kernel.org would be the obvious place
for it, and already has that language selector - but it would just be
done slightly differently in the backend.

Creating a git tree of automated translations of our docs - perhaps by
language, so that people could get only the version *they* care about
and have them offline - and is incrementally updated every release
would not seem to be overly complicated or necessarily need tons of
token resources.

                   Linus
