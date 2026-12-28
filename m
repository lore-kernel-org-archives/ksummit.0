Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798499776;
	b=WCURJYWfXkJtVkaDFOEYRBp0cpSnnywQ0N+yLyuBE+sqEph5DC04E3G6mvAljTO+3F68
	 UNGrleXPfChZuaBjjZtmyB+oYQnyppB3xUakQ4iWISXBMvjybdanDA6zBPAJwygmpDOPb
	 xVFZERQ1FVQfPg68O7HVXwFElLtvFSUsXqODeNroF+VbtaA2FwBvD+jsbyvcLvTvvygUi
	 zU4RpYtiGZIJG5QrtKLeiDKfWGnbsGNDDtJFffQHk/hyaCjzRZYMAovR9SR1AM4oQfOxL
	 IUOhRfB5EIRll05CCxaSFdLIK4JS4qxW1o7T8SBxejNgNgHOO+o18TVHRxcouadPtLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798499776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=VBhUS+IH4a8KP3syfv03cvn2tw5HAT3Z+1OwiG7NyAY=;
	b=ibixEIWpRzbKwF7cnRj5LskOdqexDhKAHZOvj8uTD5i7C7QHSOu2XSm/KnUUR1XFMbNB
	 R/+4E8KEqgH453qgm78nrU6Ht4eUQSaP+iaZVLTVWqI9JCBW58Rt4KtTg0KGftdzGxybc
	 juvuH27HjImTF74fEBwQLxFUGdw+5Q2ZKScYe6XBC5QGFLiW/KTL9DKDloilcnWAwDluQ
	 PL9tFn9XB2e/Bt9BvPBDzcZrnGwMm3IXjFu96Jt8k7nfw/QA7Sv4EbvbG3rZ3UsU2K2lu
	 4Ktsibn2IV808PkjKqNupMQXf4Ox5zu7NuVzrTYguZuJ4H75HgU/r4AnrHMQzIKXn7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=UIQxdpPP;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D374B606A31F
	for <ksummit@lists.linux.dev>; Mon, 28 Dec 2026 23:16:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D374B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=UIQxdpPP
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-86667bee4d4so3260844a34.2
        for <ksummit@lists.linux.dev>; Mon, 28 Dec 2026 15:16:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1798499770; x=1799104570; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VBhUS+IH4a8KP3syfv03cvn2tw5HAT3Z+1OwiG7NyAY=;
        b=UIQxdpPPlIxf6UY2O4ejBM9HuyT11ZSzUrA1FGUqW3j7tfuz3akErC+rSwA6T/5VOR
         6NVZ5X+ZyT5QsqLoRsRAFVLCR1QSaYPtAasrQvGsO/j+IRnKp10N/evT90gqHBZvddqz
         1VNqB8J6sytYllSZxVVW9dIEZ2xCwy20VoMhM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798499770; x=1799104570;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VBhUS+IH4a8KP3syfv03cvn2tw5HAT3Z+1OwiG7NyAY=;
        b=K9R1OACBW2qToGg2IrTkS/2o5OwkGlR+rf2PqH7XgkGdWJ1YmZL5Oe02tHLsaJLSb4
         ZfvewVTrPUfomYEidhOePIa4rv+5GeXr5rusSLyiKEc/1uI3YEbPs5hMhv1MqnFprWNT
         eChoHtY+7w8PzxPQVUO8oFKapOQSLK2ZuuHgzXncsVTWEP03s0F3oZSaNn5fNiY0RvIi
         Ctw644J9i5YZUX6M7J2M+LTKjmSHaHx2jWM2bm0NyA4eT1bCe45Gj5OU6BWIfpjmjkN1
         bBiW4DrIIkugv3EBVOopNYrXnjhYDo0kK5l2Ver6xEtNnQyyqnFXMJsQJH4BrS6s/Aam
         EHdA==
X-Gm-Message-State: AB4q+uEFLpYa+qhtzXmtG5R2Mz79h8CEbMm1TMMCyKd9aV3Y1/tzqWHE
	Fj7pmWAKynba4HmNYGSTs5Z7rQ6jvdX0ewZ9DLwNdkndQBGRsqbrq/It6Rn/J9F7meo=
X-Gm-Gg: AZFdTZfydarNnw3Cb9m8gRVUxKjv0G3cRD8TmY5nIkWBDt3rAjnCO9NLDHSmzod1Nt8
	/3FFTjNGXm6XEhmduSo377o4HhJkqQ3AnDdMZmLXTZiJpEAWHh4MO9ZvTUzoKZJkgM8Q0H+qYq+
	wtum/Bdmsoh2HZiYpvwhyLCnutLk7fJ7pk5dRx8W0qhFaDR4rjqrNXPdniE/l4wNFrrrsiQJvmg
	ZgiDUh8kxQoocaylx+YsuKT++FBbTrKR2lBjnfiBXapSOyKjG8fORM71M/gKhSyDUr8AntQ1V6h
	AqtrwZYhlIsZHn2GzsNMQLlnrCHiDQGHlVEi0z4rWDfunQKE0tNsxyf31iykulvVa0fjyLrqg+F
	F4F1AKe5KOudKHNDXqlqKMkvPyJmTbjW/F3IzEv5q0r1X1CckZPu717ce1oD8dZ0QYIzL/ie7W4
	/GvIWpizo99HByeeQuVCfVm2YFy/VbnBg15kEZsI48u85WyPQOUyh4usqnbYdBVw6gMhK90PX0b
	zTO4m7c1M+bvMsZA4M2epHBo6YHCXYqdKz3J94UTO/sXOIqsDmlf2XUnHQulDUu3vBk5pqR7T1U
	BWblAa7V1GYSXeqo55jxDQymWmP3LfTTmm18wDHZUBToU7OGr7M1fYiL0rcG
X-Received: by 2002:a05:6830:440d:b0:868:5a47:2665 with SMTP id 46e09a7af769-8685a472b03mr4416890a34.11.1798499769733;
        Mon, 28 Dec 2026 15:16:09 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664cfffe76sm29367260a34.3.2026.12.28.15.16.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 15:16:09 -0800 (PST)
Message-ID: <fa3df368-bc38-4df4-953d-3aecc48086dd@linuxfoundation.org>
Date: Mon, 28 Dec 2026 16:16:06 -0700
X-Mailing-List: ksummit@lists.linux.dev
List-Id: <ksummit.lists.linux.dev>
List-Post: <mailto:ksummit@lists.linux.dev>
List-Help: <mailto:ksummit+help@lists.linux.dev>
List-Subscribe: <mailto:ksummit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ksummit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ksummit+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: Acceptance criteria for documentation translations
To: Linus Torvalds <torvalds@linux-foundation.org>,
 Jonathan Corbet <corbet@lwn.net>
Cc: ksummit@lists.linux.dev, linux-doc@vger.kernel.org,
 Konstantin Ryabitsev <mricon@kernel.org>,
 Shuah Khan <skhan@linuxfoundation.org>
References: <87jykt5gxw.fsf@trenco.lwn.net>
 <CAHk-=whitYciZP__acsGft4ofZQQYQuSzt=MVwVHZgEtwwNqEA@mail.gmail.com>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <CAHk-=whitYciZP__acsGft4ofZQQYQuSzt=MVwVHZgEtwwNqEA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/28/26 12:56, Linus Torvalds wrote:
> On Mon, 28 Dec 2026 at 11:44, Jonathan Corbet <corbet@lwn.net> wrote:
>>
>> Whether these new translations should be accepted, though, is not
>> entirely obvious to me.  A translation effort that brings together a
>> community that works to create high-quality documents using consistent
>> terminology in the target language brings value to the kernel.  Somebody
>> who just uses an LLM to crank out a bunch of text in a different
>> language brings little that cannot be had by anybody with a web browser
>> now.  That kind of translation just seems like a way to fill
>> Documentation/ with low-quality text that quickly goes obsolete.
> 
> Yes. I think in the current situation, we could actually go further -
> it would actually be a lot better to set up some kind of "automated
> translation" tree instead of having _any_ translations in the kernel
> and have it also exposed.
> 
> I'm not suggesting everybody would translate into their own language
> on their own - even though google will typically do it for you -
> because obviously that would be very wasteful and not everybody would
> have the resources to do a good translation anyway, but it feels
> actively silly to have multiple translations in the kernel sources at
> all given how good machine translation has become.
> 
> Adding Konstantin because docs.kernel.org would be the obvious place
> for it, and already has that language selector - but it would just be
> done slightly differently in the backend.
> 
> Creating a git tree of automated translations of our docs - perhaps by
> language, so that people could get only the version *they* care about
> and have them offline - and is incrementally updated every release
> would not seem to be overly complicated or necessarily need tons of
> token resources.

A timely thread. We have documentation in other places in the tree,
e.g: cpupower manpages tools/power/cpupower/man

I have accepted translations in the past after they have been reviewed
by native speakers. I have a patch sitting in my Inbox that adds yet
another translation. Would it make sense to expand this approach to
documentation spread across the tree?

thanks,
-- Shuah
