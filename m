Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798652756;
	b=nDC1eiwr7p47RUxo3+aMehbbJcJMCqKreLmry8O+rJAfrmxFEJ+bmLRs5YAnrL31tveD
	 3d/DRPv9BxDjPQkb5DeGXV7LvnAKdKt3vrg52bPeBYBNQwDvfH/mD8/SUZskVSYvqRnEV
	 t1+1V9/SuGoiUax3rrivYR6tnD/jpRfvI6oytjaozYyJ/JkowDW4yHvst0pubEjKKuCOU
	 RYcRz9KaRkfb2YrvcuuBpqXrvGLCAhX2rgC35HwWiKCUuTmy0Hgokgrg7UanCcYp5KJ7R
	 uqIyaMM4g/q972VTleXz7wDveI0/1T5lOQp7ILnlSDrsuWRzt99Z2zSynMenqV3ZTSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798652756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=XLT+xsPku8GGgfsQMZ98QnQlsY3JGUWGwfvBdqcwOhs=;
	b=QIaM35vTvK8S1vkqDtjIMGb//buFhCEbaICJM0p+zQE3nARKuCivjCLQVPy6TrgsG9EB
	 JImVa0QReErrmdpJsNn6N28ykZ9Y2dMbL+71iVB9gyJuZaucL2+ZBo/+kB+RYRl9gkwXZ
	 Kt7q1pBmzu+pCsz+eHhUoM8qfh3Dyr+SwPhNNwgD2iV7bu8GUrimSWPDbnPK/iFYK7Pl9
	 phgNMYYjhf7Zd3hmMOorWRCBLowNHk/o+mg+rQV19h3qm0ln+m6Kmj/ImqwRi0NjZ8aKl
	 1UQXUYHB0biO8E2ZBXazCnHIRUFowcavohsVrC2SHlHQ9a9nWGzGlUaYmapwHhof3eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=Led2bx2j;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96438606A684
	for <ksummit@lists.linux.dev>; Wed, 30 Dec 2026 17:45:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96438606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=Led2bx2j
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c59f8a10782so827221566b.2
        for <ksummit@lists.linux.dev>; Wed, 30 Dec 2026 09:45:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1798652754; x=1799257554; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XLT+xsPku8GGgfsQMZ98QnQlsY3JGUWGwfvBdqcwOhs=;
        b=Led2bx2j3SMlKtbQ+D+7/ZqS+tgd40ZNQevo3LU6/GrrH1BhcobTMUjoaV+mgEHfQK
         d0gG898uqDcwUf++Sv5CWOCtXN3qsl+bGrLhm00j5JvDTtAFZiGFP28BUZ+rsBpnjSO5
         ATtbHV5JoJGMl9O6KMzPer9jg4PJh9K96idKM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798652754; x=1799257554;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XLT+xsPku8GGgfsQMZ98QnQlsY3JGUWGwfvBdqcwOhs=;
        b=OiSUyiSNxwOV9JnTeg6I00HiHQLbmY5NwlTikPPRLzqrqmtlxlpecHDhkUlvt8N4a5
         nP10GHdzlrQTrngdBu71oPosdvWXLQWDTFsd35wPXh0QJOXMo0RbpiZLhqgM20G6wy3w
         cRBAUZ7o6U+P6jdoD+mygVlXlryEntvWfqJlGXmDIvXyZ5vlLdHi35umr7+IxGcdETHI
         WENCtI/8WkJTkfOjpWDclGSUG5Q7IzNQ58Uc3K5LsBRpYYHq17HB5SWr4YY2PQjLiqoc
         ws8k8UMvfMhm1U5IeAoCaJrBMNEV4wfkzw/mdjlLt3UuJAgpB+vCtJZugcCc4DcqBTEB
         hb1Q==
X-Forwarded-Encrypted: i=1; AL+hErHmZmQVGqLcN/IrA1HBYsdBHErJMJHzi55bXw/amSrI09+vdTjAZ603MzuIYuBMvmrUEJLrDjZa@lists.linux.dev
X-Gm-Message-State: AB4q+uErQRU6f5+zHFDTtdyOSyK020hSDQOIk6eiTQOdh201OYPk/KGq
	HGTyai7aIjUe24vxMr0ILlgHJkFjjRDgaD73KiiXnGki13yRJt8Oev1frjt101vsfKjQWBxPA1e
	8d45daJc=
X-Gm-Gg: AZFdTZdB78jja0N34hSLWoHhyA9eKvrGx8aFjTcF85yVUhG4Usdja9AGZwS7oO/3zAl
	JAKzpEuHNNVrpRu+aFzWLSg0v+MIxeb4AuDqV9DWkbAkxSWqypc9GVpjRYaeSIV7uI3evlANT4u
	pZM1SwcmLjmfvRzV6Z+V6diT6tSszL0IUzHbhuDeNPq12bWw4vlP3vz6NT6pVsIudrxLMj4gf8Q
	4HkWlDB8IAOfCFcP31HZTnxTeuu6h04kq+W+Ct1HIYlwAr+2q0pfq1o1B2LLxI2gbH8mvw6xyTC
	65pPEL+PYd2TBMKHCY0bSiYiBXk24s8YYDZSfXWw2tfsHPKrC+vnCp9/Ugmr/947R6KA4+Dg5Um
	uZOZZQbabx+4PmsGFQj2viA+LntqzEt66MlN5hUOPDRm8/1xO5HjvoX0EL4YhY6SznHUX3TFmNi
	7JrGGtAaDof8jU0B64NcT+DuhvInCC465I4MnUw85E66D+a1o25+Sgqzo42G97v73sEQOe5+xGz
	/3W5VpZMtlmeUDNSIzek0GK9QaxCFj86OwrksfkHuMsoYrKTutuu9MsVqLRL3ME7UiWTtjk8gEg
	hjBlOgFn4bDlMLK7uw6q5snxqKyo35B0Himc1DFD7FhFoqhMF7ff8S2o42yVaFBj4Fwp3QNFS3k
	Y9LlR0oMEypUbdUL/6Ya0J2Dd
X-Received: by 2002:a17:907:1ca7:b0:c55:9daa:8e5f with SMTP id a640c23a62f3a-c59ea92e37amr1693117066b.49.1798652753899;
        Wed, 30 Dec 2026 09:45:53 -0800 (PST)
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com. [209.85.218.47])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6327c2sm1016966466b.53.2026.12.30.09.45.53
        for <ksummit@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 09:45:53 -0800 (PST)
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c59a1620ef2so1200229866b.1
        for <ksummit@lists.linux.dev>; Wed, 30 Dec 2026 09:45:53 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE38wN4NWD6lO6hLNvjg1BsEGHAm9wHNjJmsyHUrDAWTpueEtuZaAmnDukN5eirGPGCl5iFmJge@lists.linux.dev
X-Received: by 2002:a17:907:9610:b0:c40:b59:f with SMTP id a640c23a62f3a-c59ea92f4c7mr1437388466b.47.1798652753000;
 Wed, 30 Dec 2026 09:45:53 -0800 (PST)
X-Mailing-List: ksummit@lists.linux.dev
List-Id: <ksummit.lists.linux.dev>
List-Post: <mailto:ksummit@lists.linux.dev>
List-Help: <mailto:ksummit+help@lists.linux.dev>
List-Subscribe: <mailto:ksummit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ksummit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ksummit+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <87jykt5gxw.fsf@trenco.lwn.net> <20261228235326.GM2550@sol>
 <87cxqk3we8.fsf@trenco.lwn.net> <CANiq72nRJYEp0O746ckEYL-9qMMVwwDNU3zhx-TOLphJ3UvbEw@mail.gmail.com>
 <azSE-kw6Gw1QfUr8@wyuan.org>
In-Reply-To: <azSE-kw6Gw1QfUr8@wyuan.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Wed, 30 Dec 2026 09:45:35 -0800
X-Gmail-Original-Message-ID: <CAHk-=widS0CR7m6v_LXEhz3UBbC3fzuts6rM9r_rXy6zVdyb2g@mail.gmail.com>
X-Gm-Features: Aa3M54p2y2sjMi9rMklySvt7DBjutPotSfAiFWnd99vD5X__wiyl7XKlagA3u74
Message-ID: <CAHk-=widS0CR7m6v_LXEhz3UBbC3fzuts6rM9r_rXy6zVdyb2g@mail.gmail.com>
Subject: Re: Acceptance criteria for documentation translations
To: Weijie Yuan <wy@wyuan.org>
Cc: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>, Jonathan Corbet <corbet@lwn.net>, 
	Eric Biggers <ebiggers@kernel.org>, ksummit@lists.linux.dev, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 29 Dec 2026 at 20:14, Weijie Yuan <wy@wyuan.org> wrote:
>
> I have a bit of a impression on this. When just double-checking if
> there's something missing in my review of a new translation,
> sometimes LLM would told me: "hey, I think it could be better to say
> like this ... But it's not on the translator, it's because the
> English version is not that accurate. I (llm) checked the source
> code foo.c line 10, so it's better to write like this ..."  But
> still, we have to take a closer look at whether the llm is really
> finding an issue or just nitpicking.

Ok, that's an interesting different issue with our docs: I doubt a lot
of core kernel developers actually read our documentation very often
(I certainly don't), so things likely go stale (or were never quite
right to begin with).

So I asked my tireless helper to check things. I limited it to some
core locking documentation just to do a quick run of things. Quoting
the summary:

 "It's common, so Weijie didn't just hit unusual cases. I found 22 real
  errors in the 20 files of the pilot (39k words), and 11 of the files
  have at least one. I'd say 9 of the 22 could lead someone to write
  broken code or make a wrong decision. I read code to check these and
  ran nothing.

  The clearest ones:

   - hwspinlock.rst:326: the example code has the hwspin_trylock() test
     backwards. It returns 0 on success, but the example treats 0 as
     "already taken". It has been that way since 2011.

   - robust-futex-ABI.rst:182: says the exit walk handles a million list
     entries. The limit has been 2048 since 2006, and this is userspace
     ABI.

   - vfs.rst:901: says that without ->writepages you get
     mpage_writepages. You actually get nothing: do_writepages() returns
     0 and writes nothing.

   - vfs.rst:774: says adding pages to the page cache needs
     invalidate_lock exclusively. It's taken shared. That came in with a
     2025 commit that was updating the docs.

   - filesystems/locking.rst:597: says ->fault runs with mmap_lock held
     for read. Since 2023 it may hold only the per-VMA lock.

   - preempt-locking.rst:88: says holding "any locks" disables
     preemption. That was never true for mutexes, and on PREEMPT_RT it
     isn't true for spinlocks either.

  Nine of the 22 were wrong when written, and the other 13 went stale.
  So checking docs only when the code changes would miss a good part of
  them. Several also contradict another document, or even another line
  in the same file"

I didn't check them all, but the clearest ones are indeed pretty
clear. None of it strikes me as some huge problem, but I think that
first line is the interesting one: "It's common, so Weijie didn't just
hit unusual cases".

A separate small run of "random sampling" of other docs found the
results from the locking docs were representative - the random
sampling found very similar error rates.

NOTE! None of it makes me think the errors are catastrophic. It's just
'not right". Examples from the random sampling:

   - iou-zcrx.rst: the setup example assigns khead twice and never sets
     ktail, which it uses later.

   - sdio-function-drivers.rst: it says the SDIO irq handler must not
     sleep. The handler runs in process context and has to do sleeping
     register I/O to clear the irq. The document's own reference driver
     does exactly that, and the document is less than a month old.

   - cpu-hotplug-spec.rst: it recommends additional_cpus=, which was
     removed in 2008.

   - cpu-hotplug-spec.rst, again: it tells firmware to mark hotpluggable
     CPUs with just Enabled=0. On bare metal we now ignore those entries
     unless the ACPI 6.3 Online Capable bit is set.

   - hdspm.rst: it says to use a clock source control that went away in
     2011, instead of the one that actually works.

   - hdspm.rst, again: it says the mixer control takes two values, but
     it has always taken three.

   - pat.rst: it suggests set_memory_wc() on an ioremap_uc() mapping.
     That does __pa() on an ioremap address.

so it's a mixture of just simple copy-and-paste errors, things that
have never been true, and things that have become stale over the
years.

I think the automation could be more than the translation side.
Judging from my quick test, I suspect somebody could just run a quick
"fix obvious documentation bugs" with one of the better models
(obviously I told it to not be nitpicky, and to only look for strong
statements in the documentation and then check them against the code).

          Linus
