Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.79.88.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798560322;
	b=HhtFCK4yaw9dSC6VLqybq4tCzxgTnd/fKQL93MHyLrxuJsPEW1PsrWrP0E/kWF4mssQf
	 LHDfNyxR8mS8xaERfFUnNNNhb0FtWZAxbYXG5EFXK1G+dHO/3SaBSXNVhWt9l0qXVgPQH
	 zire3FJdLH0QD5Rywm++F7JdgT0uQ4Nbji4GNOQXU/lUZgB0EvDBjkvQcyLpTBvIUwHdc
	 dLumJyqz+k3fsmhMhowKJbbNAQz2qBh/rNGmFCt6qyrAHygt6N4wEAsTROczkShv1yb82
	 RNCHaiaLqU+2NGI2ZueEJvheU1MBYnw8fH8bb56BTn8wZ15NVj3dKG9GCvZtaJZFAFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798560322;
	h=DMARC-Filter:DKIM-Filter:DKIM-Signature:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=jMmbf83OvA0RehyLGLvunE71NExIcMQt2HDdrJlokgY=;
	b=xYiamfttDqL/Ykjpfl3/eyONxZ3MjvYLTXDTV2HWbXGxqySbNQsQfWk9m4LLzY+cluRX
	 hsD0O5iDpDJ5uHujizx986e3Zv40i8GD0e+IoqcGX6aemUNdEPyJ7otPZBoiaVudOJSjl
	 2iQbzpEKMmaQnCHoUnNnbdxu00WTDRNuKX4EAGfmraFmxgCBTpEEKfMqe7T9NgmtLek5j
	 oYxMHtoaob5LtY6J5o8rdvEqgH8WjIxpJR1oZ1yN+zGtdcCrYlNYHr2uC+54GyQ8BkA7A
	 r6W5osELJAWMGZb394SRo0GBHL0qwLV1N+VSSr9Vb4gW/IAtfXSljWON+5mKHa+7htA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lwn.net;
	spf=pass smtp.mailfrom=lwn.net;
	dkim=pass header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=LjLtqZs8;
	arc=none smtp.remote-ip=45.79.88.28
Received: from ms.lwn.net (ms.lwn.net [45.79.88.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C09D606A31F
	for <ksummit@lists.linux.dev>; Tue, 29 Dec 2026 16:05:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C09D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lwn.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lwn.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=LjLtqZs8
DKIM-Filter: OpenDKIM Filter v2.11.0 ms.lwn.net 5AB584091D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lwn.net; s=20201203;
	t=1798560320; bh=jMmbf83OvA0RehyLGLvunE71NExIcMQt2HDdrJlokgY=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=LjLtqZs8B9ns30AxQKQNetX4dLBwgHbiywawI44GTebdXpPbduYFSl/zTkSLxMtB7
	 0A/hH4mXC3MbFWjc+HaPIaEMf4MiLHPq6Udwk1p0cKOyXG8amPJzJ43LUqL8OBwMLS
	 obEtgBRm5UDb7iwqLLr4jY9L5VY4Y9pmwTVUITnN04JDDVm10RJkUXn1UH5ctADKUK
	 Cadh4abt9bt/XA33GCMs4Zu97Ev+P7vIwg1ZdMzFxMUKgSI/j3BgDYrJacPg7fSIeb
	 Xdh1Rrgb41E/cf+hu3pMe1JkMSUGwPnXGpIzVgTD+gnHQTn/+ejF9uKifzd6Nk/fML
	 p1FTve4iBIX5g==
Received: from localhost (unknown [IPv6:2601:280:4600:9f::1fe])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by ms.lwn.net (Postfix) with ESMTPSA id 5AB584091D;
	Tue, 29 Dec 2026 16:05:20 +0000 (UTC)
From: Jonathan Corbet <corbet@lwn.net>
To: Eric Biggers <ebiggers@kernel.org>
Cc: ksummit@lists.linux.dev, linux-doc@vger.kernel.org
Subject: Re: Acceptance criteria for documentation translations
In-Reply-To: <20261228235326.GM2550@sol>
References: <87jykt5gxw.fsf@trenco.lwn.net> <20261228235326.GM2550@sol>
Date: Tue, 29 Dec 2026 09:05:19 -0700
Message-ID: <87cxqk3we8.fsf@trenco.lwn.net>
X-Mailing-List: ksummit@lists.linux.dev
List-Id: <ksummit.lists.linux.dev>
List-Post: <mailto:ksummit@lists.linux.dev>
List-Help: <mailto:ksummit+help@lists.linux.dev>
List-Subscribe: <mailto:ksummit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ksummit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ksummit+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Eric Biggers <ebiggers@kernel.org> writes:

> I think translations only belong in-tree if:
>
> - They are maintained by real people at a higher quality than machine
>   translations.
>
> - They are kept up-to-date for every kernel release (since documentation
>   changes fast, and out-of-date docs are actively harmful).

That is an awfully high bar, given that the English documentation is not
maintained to such a standard.  We have a *lot* of outdated stuff there.

> - There is a clear and effective policy that regular kernel patches only
>   update the authoritative English copy, leaving
>   Documentation/translations/ strictly to the translation maintainers.
>
>   (Maybe that's already the policy.  However, in practice lots of
>   patches update both the original and translations.  Clearly, people
>   are spending time on it anyway.)

There is certainly no *requirement* that patches update the
translations.  It is not often that people do, but I don't see a reason
to tell them not to if they want to...?

> It's a very high bar, especially considering how good machine
> translations have gotten.  I'm not sure the existing translations meet
> it, let alone new ones being submitted with LLM assistance.

A good translation project, among other things, tries to maintain a
consistent set of technical terms; machine translations can be much more
variable in this regard.  I do think that the best translation projects
bring value.  Having translated process documentation in particular
(which is where these projects normally start) is, I think, a way of
bringing people into our community and letting them know that they are
welcome.

jon
