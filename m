Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.79.88.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798487043;
	b=30oc9tkQIs2npd8rRzeUFdjXt6hHWUtfkg94689FivG61OIeV3OAgkDntN5BFqYu7xix
	 Gj8ydZqdMnT3TfX/ziyX3bUdGSEJ1Il1Kq+eH9kiNhpMR4E6O46TGGkaov4KliGxwhxEu
	 54qNSD9OszJeDA2uQc7y9KW/VwaNkA3gtoMZRBo151JQ9UVXdMT/Z0Qu76Fuc+4Pnh8PY
	 w2eA8P+X1vV5qTTYmRiceKjGPzCtiGuhyHlXkDFcYnyVwJIw4ZZz0O3lBb65rCv8dPeJ/
	 dcTIuLgki8sRM9Z1lsZWPHGE2U1+5FHNAf3EiII2tiIvhF0s5bC62fqCa98q5JjH9pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798487043;
	h=DMARC-Filter:DKIM-Filter:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=JSRjdpYA+BYDCcQ4Cb9wlbfcTvvMO34QCeiU0dCNww0=;
	b=pxNKP0Hw0PRRyK0Nn/vaa/njC/ACLJNYXb7KjxyfreFe2iYz5K3+aJ/TCz6tGZYjWctS
	 XPPImuFIvvUdWG/wMyTs3lzkpaln0cdF1hvSJqm3oBNH5eQ49CJQ1/ypfSdhsPpZgIhN4
	 9Ie3y09r//c2t3R8wbVL5tfle1PB5+yB9/cJ9dYY4Xta8o9DC3fNovcWyC94fR4PTn44E
	 MYBbrgulmgTjmv1tt+cnCIa8JtYwRscaqHHInLDJwlkahh2qicLNY5UeyRaO+Q2W1ZLyy
	 leKZEVrRE3D2jVmW0IiVZNQLJG4jJCV/1eChajLkKudlCSLRV8U0OFCeoW5lbxkCWCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lwn.net;
	spf=pass smtp.mailfrom=lwn.net;
	dkim=pass header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b="LGbreg/i";
	arc=none smtp.remote-ip=45.79.88.28
Received: from ms.lwn.net (ms.lwn.net [45.79.88.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72D7D606A335
	for <ksummit@lists.linux.dev>; Mon, 28 Dec 2026 19:44:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72D7D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lwn.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lwn.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=LGbreg/i
DKIM-Filter: OpenDKIM Filter v2.11.0 ms.lwn.net 098F84065F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lwn.net; s=20201203;
	t=1798487036; bh=JSRjdpYA+BYDCcQ4Cb9wlbfcTvvMO34QCeiU0dCNww0=;
	h=From:To:Cc:Subject:Date:From;
	b=LGbreg/iOMAt8fbDt3o0RjezlDn8by0XzhpPnrrVWGpVv6nbJHuUPKgWrpTW3w7o/
	 EyIhUHUMrmnf/kD5CLayrK+iUgTB6ePKzSESPWBDZVdNQ2BCnGkhRP8xH3MsueaUOR
	 mEkX0MN96ogiEgc1u8hOZyq8COOEvj0uGjyMOhn8nMxWGHNtkCenxvI43mylr0l1Pn
	 nxQ3T/1A/NPuZIL1M4RtG0Pe1MMZ8Yf6yScnj4PDZqC7wQS6uUBqPlAoWhERLZ2GJ9
	 zUU9D5e+elyL/c/nUbyZfgrtYpQ2mWPJPLIQNIju2ZwpaRh6+vAfz0qHjZ0C1BwybW
	 2+Qme658WsZKA==
Received: from localhost (unknown [IPv6:2601:280:4600:9f::1fe])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by ms.lwn.net (Postfix) with ESMTPSA id 098F84065F;
	Mon, 28 Dec 2026 19:43:55 +0000 (UTC)
From: Jonathan Corbet <corbet@lwn.net>
To: ksummit@lists.linux.dev
Cc: linux-doc@vger.kernel.org
Subject: Acceptance criteria for documentation translations
Date: Mon, 28 Dec 2026 12:43:55 -0700
Message-ID: <87jykt5gxw.fsf@trenco.lwn.net>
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

The kernel documentation includes translations into Italian, Japanese,
Korean, Portuguese, Spanish, and two variants of Chinese; that list has
been relatively static for some time.

In the last few weeks, there have been proposals to add translations to
Arabic, Hindi, Turkish, and Vietnamese.

I have been supportive of translation efforts in general.  They help to
bring developers into our community, both through the translation
efforts themselves and by making the documentation more accessible to
the vast majority of earthlings for whom English is not a native
language.

Whether these new translations should be accepted, though, is not
entirely obvious to me.  A translation effort that brings together a
community that works to create high-quality documents using consistent
terminology in the target language brings value to the kernel.  Somebody
who just uses an LLM to crank out a bunch of text in a different
language brings little that cannot be had by anybody with a web browser
now.  That kind of translation just seems like a way to fill
Documentation/ with low-quality text that quickly goes obsolete.

Of course, telling the difference for a fledgling translation project is
anything but easy.

So I'm looking for thoughts on how new documentation translation efforts
should be judged so that these new projects can be treated consistently
and fairly.  Which hoops - if any - should a translation effort have to
jump through before being added to the mainline?

Thanks,

jon
