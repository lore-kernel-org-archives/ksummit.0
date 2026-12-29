Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798580550;
	b=s6+qMcQMXyD6l1U8jsjCvt0vs4JHVyVVlUuX1kaJ9BXkffZaCB4m4RY6jOb3IMbMNazC
	 0VkmAEKqISpYcciKILgdjQIJa9rDMY+mYp0wlZXJyh5Z4kXTceGsSgoJn+7JSIFLHAEOZ
	 KMzUKYqTO6jUI1Eu6s0iK5eFk6eOM8KuFZUsQZ5Hc3sQ6yRCEyMj+4JK3l23KoUnlkvUl
	 bQCE+Ae9RUhH+tkNz2OtERbk3LpTl2MpCBhQTGQQqKKC2X4q1u+BjOvL2LlvnccISwHlw
	 x4juG07MjUU2ZBxbgO6UIcs0bjRcBC7vuYfbqrfiULgABMt+T5KI2rDZ+uv8ibg673A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798580550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=s0hfNDi5Fh5EVRh4/Q06H6tTU/LUaG6RyaF4pVYU3qU=;
	b=0u/8vlYqNycj90d0jyGDU5ANugRS+xmx+wcCNw82g8LCpXp1uKePFFymjXRkUYG7vIaQ
	 qa358u9JqlWUyW7ArHvxvmqn4QYNcwlZVyPozSLsk37LNTPLAj+jnsHVU5A1AosjVl4f4
	 PqwtwPjihRtx0Id+eCHjADxQ+i1HdDUsQsfG7e5NfbIfi63t5VJLnhll+JPJnbKATSCaN
	 obGl4X9jVOtrrVcDg80OcLDH+cL5FfXNtZ+zo+3hpx2UqRZaBrZycFNf0wHQfMzTmubrP
	 P9hX+jx6DotDottUeAe5/Sb9i9G6cEhI1tbVFE1p9UKAuMLmffajswHncud1FOynHTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TdpjB7TQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5FC5606A31F
	for <ksummit@lists.linux.dev>; Tue, 29 Dec 2026 21:42:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5FC5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TdpjB7TQ
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3bc583ed90bso8447261fa.2
        for <ksummit@lists.linux.dev>; Tue, 29 Dec 2026 13:42:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798580548; cv=none;
        d=google.com; s=arc-20260327;
        b=TmHfpoeEDm0VpzVN2WvWQzbU/2uWjM1k7MLWBKDEnrrSzAlaGOvCTjrI8h7eOWujK7
         4zhuK5Elp3kKgEoo3hoqxeOCAE1IBL/GoRK+cibjyOQTRJ2dPehQ8ZKGQ+iIlCLyczJs
         Z74DwPnPd+W5S9tk+CX+XwM2VnE4ouUWysUh0PNDptmjN8iHTD/z53nEQ+06aAg2N+ev
         eIxI5LzDILg6kuHxXby5cyTT0JDd5CBVzgsSdZGGDsnt7351Xl1a1D6bpjoRU78NPpng
         lW1Vi8ROfoI+s3eiSx/nhZI0X1uJlsh8MtRmTOANlcXfeYzoHppncfLESMQjmdILi9X5
         3o2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=s0hfNDi5Fh5EVRh4/Q06H6tTU/LUaG6RyaF4pVYU3qU=;
        fh=PuXjKZevN1ZVyd0yVMiSGVfTUF+CtpqWVplPh22f280=;
        b=e4mi6oFkVYNlT1f6TFmmmrQVB87Surfsfm7EX0CqEd5DtSU1Tzji7WD0onqGwkH+LS
         xo4QnkvRWq5b5IY1XKbOXmv829OAbuet9wWz4nnuOT7Kc/6QuluwGJeZ2ojxO5RGiUs8
         HmeVYeQqs96GxhDDOHC4d8xKBiHpOoc8JJpqDUxDTH7vdlaQVOidwZ0m7RLQif2Wn8Wm
         B9sl9Rv8U2ioR8zjhrdV8qEqgUtJUklIArton9GAZ9uKgx0nb5Aihc0tI6Yof2U2nKly
         ghh7L5UBN1TkpER7zjwFOccZb5hiVO5SVWItUKSkpbwiNvapEl7wCNFKqboT8CCtY5Ud
         BwiQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798580548; x=1799185348; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=s0hfNDi5Fh5EVRh4/Q06H6tTU/LUaG6RyaF4pVYU3qU=;
        b=TdpjB7TQbHyCz9AXVm3ipJUDxN4Gu/F0N8RqsUT82tFkywGdD5td/64BiHzr3Uw6HN
         JhAunt4kkAoJWNtnJalMM56DEgtJYBcnMEWh+SWPLOc9PDrhdmIjMo6cMLOvy0iKm23G
         SEHy2M9W6xnaUeNgA2bpVG2M+aw2QnE4k7X1nOfd/6/yik60HLrJJf5S/JlIxEXKiN5s
         Rx6ljpwVTOzRTW7OUiUQhbFLtsQFRFFAZ+qVSFr+8ZEJyi8AC0vaPUzSxbZzwlwBiw8j
         DEKqxrTenkthTX/zwzdsU+wO5C/3usyrmb+hJPitaQ4YNy6CvxVBXeR573WiqWSi8wVe
         iFjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798580548; x=1799185348;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s0hfNDi5Fh5EVRh4/Q06H6tTU/LUaG6RyaF4pVYU3qU=;
        b=eYwoKvWCTPA7Njzbk/YA4BveCrCJOzKtIm2ZPtHGEMaw8cpj23yv7aF5xocvX9ZLAZ
         12EM55JjUh2OgCLraOhkqEmhyWlA9CEW+x4MWIS34n6Rxi4W+rZ1OkmDvNPSAbi46hbD
         RCmhhDv5VxdMieUpYlCDFUlfajAC82DNiMzM3DM903pJrZ+TT6orIyNXQQ/9ASOdATS2
         bULXSOTScILL95UVxypowGU9YBXQ8DmzMihtjQ1c1IdZx50aaXtF9E8WEKdSVMsQi+8V
         KOM3/oJ2TEgHg+ztJd5t3l+5po0Er4CztqjkGf4jqVRkg1e2G2jFIaHApF8cXZnBfibD
         eLcQ==
X-Forwarded-Encrypted: i=1; AL+hErFEtSBsJCmRuTAv0RRvQTCDtEfQonpOK85BqH0O2f+jsv3vb2Qs4e4EzPqS8ncdQsXAZYmhhCJY@lists.linux.dev
X-Gm-Message-State: AB4q+uGGq9OJyRoX8OOmu4JnfHZlOFLnHyabS6caBeTleSEO64ezXtVN
	n0hEKL36y7OOBCOQtHPu8a9KQ2D40ZOqw66Gy1JSqJCT3Gh+jPxmYtr9k6diRB6LNsLfeLkzKXX
	GzuD26pqjGo/SGMbdz2wyNQdHktLn3m4=
X-Gm-Gg: AZFdTZeO/BRDG4OMst/JD8Cxt48sGK2G9hoBJb7q/0uFWnLNmcQamZBXZiDQe2s5WZY
	tV1ILZq4EbcxKOpu9VcTMjQQ8EPGrsz8X550Yc9Sy/3M+fCJ78JnUAkwThwZ/8wKH6vx3uNccVY
	KiZ/d8sqr6Q4Gr55n6FhLyyCTlBAg+zzdYMTQhNnLpg8k3XxBTYfuW1jiR1BgVsseEpVeZh5GN/
	nDaqIJxSdSzb62oVTpp4GCp0wgyAZ36k/fGChopJZgCHZve6AgabCsJHJKrpKXLkuk1MQqhYyJ/
	Wj12zw47NOciUw3JgTi532UigVAVnAlAWrI052zkTaLav8uP5UQEmnc7JbdU31RrHNKev/rdaYS
	WUMSab+Sh87a3kV6GZ1XZq6nOdHZKio6sY8VfXFA2PUsgP8lvP1BUS9b29YtSzfkM+3bwlR5AG4
	zVuy89Wb+jfT8S7WVftnSikyZ6minf9wvhfbSXsMcr4irzjWavKgv9L6PBWkDOLfo2Ty3xwzFWQ
	009mXgkmPfpEsgoX3O+ahHBbarDywqdsdNvYNRdoHsFcwj2IQfvcHiWGroIwy5T2Vjv9S3stzbb
	nZNYj2hDoF0F8V74
X-Received: by 2002:a05:6512:31c1:b0:5c3:99ad:64cf with SMTP id
 2adb3069b0e04-5c5a401f811mr6767558e87.6.1798580547411; Tue, 29 Dec 2026
 13:42:27 -0800 (PST)
X-Mailing-List: ksummit@lists.linux.dev
List-Id: <ksummit.lists.linux.dev>
List-Post: <mailto:ksummit@lists.linux.dev>
List-Help: <mailto:ksummit+help@lists.linux.dev>
List-Subscribe: <mailto:ksummit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ksummit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ksummit+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <87jykt5gxw.fsf@trenco.lwn.net> <20261228235326.GM2550@sol> <87cxqk3we8.fsf@trenco.lwn.net>
In-Reply-To: <87cxqk3we8.fsf@trenco.lwn.net>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 29 Dec 2026 22:42:15 +0100
X-Gm-Features: Aa3M54oNCyMudNv12V_Zi2pd6ZyObGd2ir_mD2HWNLZSt-_-nGeAGvzipPAH7m0
Message-ID: <CANiq72nRJYEp0O746ckEYL-9qMMVwwDNU3zhx-TOLphJ3UvbEw@mail.gmail.com>
Subject: Re: Acceptance criteria for documentation translations
To: Jonathan Corbet <corbet@lwn.net>
Cc: Eric Biggers <ebiggers@kernel.org>, ksummit@lists.linux.dev, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 5:05=E2=80=AFPM Jonathan Corbet <corbet@lwn.net> wr=
ote:
>
> A good translation project, among other things, tries to maintain a
> consistent set of technical terms; machine translations can be much more
> variable in this regard.

I think one could have automated translations (at least LLMs can
follow a given style, to some degree), while keeping maintainers in
the loop and new people still welcome. For instance, it would still be
good to review the most important documents to be accurate, to
organize the set of technical terms you mention, to pick the right
voice, to sample the automatically translated documents from time to
time to find ways to keep improving them, etc.

If wanted, one could still know which ones were fully automated / not
reviewed by tagging them in the generated output. And, like today, one
could still refer to the English original when needed, so it seems
like a net win (at least from that angle).

In fact, by doing that kind of work, i.e. having an LLM go through
docs, it is likely more issues would be found in the English
originals, and thus it may be a good way to get improvements to the
source too. So we could get a feedback loop. Plus more languages and
thus possibly more people involved in general.

Cheers,
Miguel
