Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798604034;
	b=0osW18ry584FCujUgb5ER6mVOxWKqChNWt7gyFrdkWoO9yYts3UiIiW/fiXX4oiFrT5+
	 3D0vnUF+ejrCJVwfNmUEpROi9mK8qotutOp+s9el8xqxJWL9ccw/7hGtJSewNOi09VIvT
	 umVKOlhwygvGsHf2qd7pEzzGhGAul65KTeWbYBRwKsm2iG11CHmdKdheyJuagaJpbaU0P
	 wMzKVjIKavYnmVh53V7ylHAmgD4aj5HLtTWNSdz5rQKxOjo9hplhq8szc8XAxcQjCesFj
	 LBhqDMFYYuIvc//8hM1vG9znMbyBsul5AdeKjXJTm6elTaOMnGB6I5uX9ld5yqaygJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798604034;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=zXxhs8dwuRgQUaDZhWj7X6qII4lJyXFbevKn1hbz6JY=;
	b=WhCh2zVP17ILMjlxUT/dO1jEitefAsADyyIoyw87ayKfPN1UrMuOZzJdzd24JEsUrMsM
	 oAVC8jBbVUnPiTB+cScV34Ge0enVp8V2fBVikswH88QWGLJvz9Vmpa0vwm8/bJRDjTT70
	 9cnWwDNwKav/WLApFv3MGGQLiby1blsVtO0gfuGT3d/qD8F16FVrDmbTQ0VeBuLIStTzB
	 rxBGF8cVMWvQ+n4dcWfkzrVAQWgS2xkxN8lC9yhccoF5KWyXXFzvlOUgtUN5Zu5kTCpmL
	 IqI2TTJr0r0Uuol/0kD0HXuLABikzQLopoIi0H94DodzD//7WLZLo5vg8NetSIn0fnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=r1RgYHxW;
	arc=none smtp.remote-ip=95.215.58.181
Received: from out-181.mta1.migadu.com (out-181.mta1.migadu.com [95.215.58.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3348F606A31F
	for <ksummit@lists.linux.dev>; Wed, 30 Dec 2026 04:13:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3348F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=r1RgYHxW
X-Envelope-To: ksummit@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=hUkyy57wK99XlHXE3d21dEzyruEnr7RB7+5U2mWOK3A=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798604030; v=1; x=1799208830;
 b=r1RgYHxWbX/vrxW6bCVFn4LzhiQAOo8m2/fodY7hbzeuTOsCxerZ370XptS77u6MSwTNL7ra
 fFpRkBD2VpnUI2CAa1tQfwyXuNcNOt/uMPx5nb3HrjjvP4rkrLH5Y+BRSP4d5itCzA+IMREvDc9
 eOPrEFElPw8v0pNOMn/ly0ZIQPCR8Ix9Rct67su2GBuqw0enz/b+Z4D5O+9KOUG1BFRPGhqpcAq
 /Q1QQp5pnRDy8cymeepP9GxyrH0XJRSaRFNfcm6+umBblqE95NdieYEB85sheT+Urofr59DDCfE
 JqL8YYPC8kx4c2CDRfepaYPIqnytGlWk/14pZA4pF0F8g==
X-Envelope-To: ksummit@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id f51d9c3506e76187;
	Wed, 30 Dec 2026 04:13:50 +0000
X-Mizu-Trace-ID: f51d9c3506e76187
X-Migadu-Flow: FLOW_OUT
Date: Wed, 30 Dec 2026 12:13:46 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Cc: Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>,
	ksummit@lists.linux.dev, linux-doc@vger.kernel.org
Subject: Re: Acceptance criteria for documentation translations
Message-ID: <azSE-kw6Gw1QfUr8@wyuan.org>
References: <87jykt5gxw.fsf@trenco.lwn.net>
 <20261228235326.GM2550@sol>
 <87cxqk3we8.fsf@trenco.lwn.net>
 <CANiq72nRJYEp0O746ckEYL-9qMMVwwDNU3zhx-TOLphJ3UvbEw@mail.gmail.com>
X-Mailing-List: ksummit@lists.linux.dev
List-Id: <ksummit.lists.linux.dev>
List-Post: <mailto:ksummit@lists.linux.dev>
List-Help: <mailto:ksummit+help@lists.linux.dev>
List-Subscribe: <mailto:ksummit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ksummit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ksummit+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CANiq72nRJYEp0O746ckEYL-9qMMVwwDNU3zhx-TOLphJ3UvbEw@mail.gmail.com>

On Tue, Dec 29, 2026 at 10:42:15PM +0100, Miguel Ojeda wrote:
> On Tue, Dec 29, 2026 at 5:05 PM Jonathan Corbet <corbet@lwn.net> wrote:
> >
> > A good translation project, among other things, tries to maintain a
> > consistent set of technical terms; machine translations can be much more
> > variable in this regard.
> 
> I think one could have automated translations (at least LLMs can
> follow a given style, to some degree), while keeping maintainers in
> the loop and new people still welcome. For instance, it would still be
> good to review the most important documents to be accurate, to
> organize the set of technical terms you mention, to pick the right
> voice, to sample the automatically translated documents from time to
> time to find ways to keep improving them, etc.
> 
> If wanted, one could still know which ones were fully automated / not
> reviewed by tagging them in the generated output. And, like today, one
> could still refer to the English original when needed, so it seems
> like a net win (at least from that angle).

Yes, I think we should make a mark on each page to say "It's fully
automated so something might be wrong" or "Though it's
auto-generated, our friendly maintainers/reviewer/local community
memebers think it's good", *if* we are going to adopt this idea or
Linus'.  We were planning to do an auto notice like "This page is
out-of-date, please notice" in current translations, but
sadly didn't have a chance to start yet.

> In fact, by doing that kind of work, i.e. having an LLM go through
> docs, it is likely more issues would be found in the English
> originals, and thus it may be a good way to get improvements to the
> source too. So we could get a feedback loop. Plus more languages and
> thus possibly more people involved in general.

I have a bit of a impression on this. When just double-checking if
there's something missing in my review of a new translation,
sometimes LLM would told me: "hey, I think it could be better to say
like this ... But it's not on the translator, it's because the
English version is not that accurate. I (llm) checked the source
code foo.c line 10, so it's better to write like this ..."  But
still, we have to take a closer look at whether the llm is really
finding an issue or just nitpicking.

It seems the topic has been expanded a little bit, but of course I
appreciate all the inputs about improving our translations, as the
bandwith of reviewing is truly limited, compared with generating new
stuff.

So back to Jon's question, any requirements for accepting new
languages. Should we consider how many potential readers will read
that translation? How can we believe the new self-recommended
maintainers will take their responsibility? (Actually that friendly
author of those initial Vietnamese patches emailed me privately,
said: "Yes, I am the Vienamese translation maintainer.", without
directly replying to Jon's concern publicly on list.)

If we are introducing auto-generated system, which languages will we
pick? Do we need to provide translations for all English documents
or only some of them? What if the current maintainers do not want to
/ can not handle all the translations? Considering it needs tokens,
will k.org self-host a model or depend on others like how sashiko
does?

Thanks.
