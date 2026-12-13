Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797195437;
	b=Jhb/r25BOlFe1gOJ2dQBdnuC8yv0tOOUdVZlVJr9jGy4UFQysX+CV3wXENPCZSz0Mtmp
	 Ki0mT7Sw8O6qjZALkPGFtqnV2puP3IpXFbNItiBPThWs941kMz7AAiKxBOOp0NfOzUfkP
	 yoY+GO/Gh+38uuuNni6OHgHX1IOMBVUGtd05pxzDchdBsSGFuqRDtHmJKihDRQ4LCICU4
	 KAPfS0Qo1MPP8dUQjKtZfy8s99cD1y1cNy7hkQ13xWr27NVHMNnlm+xyKdL0//2ZMstRo
	 QBQUkMKqeZ8mxcvLvLOPA9hmtENCFSmh/InaLw+wITLUfRgljTtdYeWdcrvyAdItoRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797195437;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6IBW+wcNUqBJ5CdaVX0b0gDvQxu7Z41efMVmjSQiJIA=;
	b=yaXnInUMFOOOTstlOm5SMWq7pRd6E6zbOkSa199rjC1tkEL+I9mYsQrpTqV4BJ5xmQbr
	 8U48HDjcJSH3k9GITRJxr40O4wieW9xPcE/aqUOm8EUMbugTTDOnQOjjUbrB2LM3HEBYN
	 sejlYCyQB6z4fGm6aqnKQN+YNvReUru3LGpz/7x+kwSAyya5BxcUbkCetraXoi7ZAqcgt
	 +fnT8+i0zGkQtNewDeJGo178jO2xq7cHzMSpKr6wtpYNnAWcR7gvSxhzkaVT9OYAfSbtv
	 O0lgeDgF8T/hdpdHnBc4MtTJzZxHksrhBfmcAebCu8+fFAx+40qouhDNs9ZPhHsWCTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=teslabs.com;
	spf=fail smtp.mailfrom=teslabs.com;
	dkim=pass header.d=teslabs-com.20260707.gappssmtp.com header.i=@teslabs-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tEx7b092;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D44A7606A327
	for <linux-remoteproc@vger.kernel.org>; Sun, 13 Dec 2026 20:57:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D44A7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=teslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=teslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=teslabs-com.20260707.gappssmtp.com header.i=@teslabs-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tEx7b092
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so27021825e9.3
        for <linux-remoteproc@vger.kernel.org>; Sun, 13 Dec 2026 12:57:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=teslabs-com.20260707.gappssmtp.com; s=20260707; t=1797195435; x=1797800235; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6IBW+wcNUqBJ5CdaVX0b0gDvQxu7Z41efMVmjSQiJIA=;
        b=tEx7b092oycPeoCZtNjeMd1PrMZfTHFGczIzGwm0G2dp6ho8rMihspGqvAR+QwgCzi
         IKYj8VRhRu5pdHaxypHInviNd8PFXD9SFTZEVNAp8/u1gwzu6iCuuEC8jfFZzbStx/XF
         nrZWxV70nnJ7BwWoysl7FYRt7xJJecFKutOFG6reAFXEoCAjTDUmOtHu3QnJfDuqnz1H
         0ulcKZeY/dr9LroZmz0MLhCNS0lHLkH8s3Sfx0obtDTNiap8oHojU/MuAZVAZ+AwJ122
         /nZB0BJe5JC1mcOLdQsCesCH5vO/PdcpdZ/fztawjVQwkWI1ZXSVVphLi+Dl0hIaugJs
         ZiQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797195435; x=1797800235;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6IBW+wcNUqBJ5CdaVX0b0gDvQxu7Z41efMVmjSQiJIA=;
        b=pSbi9ITTfEKII9ZKrnnNU65hH4y2hcalBhTG/BczNSOaJbbN0w+J4jM0cK5tqOSgPS
         EiDPAXYWVGR4I/o/6ahbtc4VpHTh9CRGAhv+GSwqriM7FHLgQjkD8BAPT62xETCi4r7B
         aR8f2fGoSRaBHEvxh8Nd74bV3PHTlj1AjaIZO0CPl6JAbkeOG8VxizD0Jau6/Rroy7av
         sjAbjLQcQ0ZfTiCnQx69BiWNkYih9WBqssXwx1WkzPxRv46VsFgX+3R+tKUXs0Y1GUTO
         EsrCFzSLOJxjrb9JtjfkP4L7hgPnlNRQwggH13PFE2hfU4MNo5B9cuHJnKwkk6FCYNxJ
         +aXw==
X-Forwarded-Encrypted: i=1; AL+hErHptN+xE/wRBcA7A6/91MleeHdTBz5Q2xlhdpUtKWQ6N88zD5KWkCrAX+QHIJxVsLvt3p7/5P09zosnlFHwxJ/6@vger.kernel.org
X-Gm-Message-State: APuU4Z9v8wikiLl9wfcJ10I8kZe2TtAFhUyQShq7cSyYvcRrEiv9WJF5
	P+ps17Tbo9FsrHsaXiM4et1MWD3LYz9u1ZA+LiFzb5X+CFUW9CRSencofR8gC7+kzC4=
X-Gm-Gg: AZFdTZd6M5aFE6i3cP36wQuLmgScVvQ3cuuRp5DdVGoYH7MS1lgczilyTLsYWQGYEED
	18xQHAObyMFyv1M0n6WHeki5iN2PyXjm/0ueBmH821le9eKQ39D7LSFH+7jN1gZiKhqzGUa0wy5
	Hik4zPdumRDbzMEA/f8OakJDMlXbPE5QJHFVj7dNYOtIAr8vVtdtNpj3N3ocfiOe6H+k/gwhjYs
	yew/gb3ab7JyuWirLhoPgKmaV/9rrkc6DnYr+Q3hR+jjaZu6Eqjvqf0XYGS9IImmj4k6zX1plsd
	I9/TJURQ7o9yD/OO1885W3Y6MdJ8PpT1zRRX80xDblLMwTz4oLXFOBDoRRg8H0aGkSpPMCbdVR2
	T7HGZumL//3U0QjIlNvJj5cVMwWdohgLfad4iK/JbseKJz35pCOcODiKaIUIP9wtyPZYVWRvEzp
	HmVs8+VTT+6fTzSymCyfK+Fo7e8mckcXovAP4gDQGcX6dg5g31sA1lyAx9kDqYmfjzMLLn7MPqX
	ac81L1vyLLXYLtYu0D+RaNQSX2mcbu5BASCELJmT3pe7DT/f+xe7lcG/h9KupZRC87a1PvwSq0Q
	YB27r9Ccuqdfgg5tl8TcYzWHU7BntEKowQkzaDoKXn+JH0Pg4X0H/NWR9LBQSxGFdPaA3Mlwlvy
	Tlual/HcOlAw=
X-Received: by 2002:a05:600c:b8d:b0:4a1:6992:f861 with SMTP id 5b1f17b1804b1-4bc368171bdmr84697125e9.1.1797195435186;
        Sun, 13 Dec 2026 12:57:15 -0800 (PST)
Received: from localhost.localdomain ([139.47.121.129])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd7f355eeesm55901735e9.2.2026.12.13.12.57.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 12:57:14 -0800 (PST)
From: Gerard Marull-Paretas <gerard@teslabs.com>
To: Arnaud POULIQUEN <arnaud.pouliquen@foss.st.com>
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	andersson@kernel.org,
	jassisinghbrar@gmail.com,
	fabien.dessenne@foss.st.com,
	baolin.wang@linux.alibaba.com,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com,
	devicetree@vger.kernel.org,
	linux-remoteproc@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] dt-bindings: hwlock: st,stm32-hwspinlock: add mailbox cells and interrupt
Date: Sun, 13 Dec 2026 21:57:13 +0100
Message-ID: <20261213205713.3260-1-gerard@teslabs.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <366d3049-248d-4f3c-bcfd-ca66cf8a69d2@foss.st.com>
References: <20261125135231.98914-1-gerard@teslabs.com> <179666299634.1007109.8835763286712470402.robh@kernel.org> <366d3049-248d-4f3c-bcfd-ca66cf8a69d2@foss.st.com>
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Arnaud,

On Tue, Dec 08, 2026 at 05:59:48PM +0100, Arnaud POULIQUEN wrote:
> This binding seems to be for Zephyr, which uses the HSEM peripheral as
> a mailbox on the STM32H7 series.

It is for PebbleOS, as said in the commit message. Its STM32H747 port
runs on both cores and uses the semaphores as doorbells between them.

> The HSEM Linux driver defined in drivers/hwspinlock/stm32_hwspinlock.c
> does not implement the mailbox support.
>
> In consequence, do these mailbox bindings make sense here?

Right, no Linux driver uses them today. The binding describes the
hardware, though, and the doorbell is a function of the HSEM block
itself: releasing a semaphore raises the interrupt of each core that
enabled it, whatever OS runs there. The interrupt line is not described
at all today, even though each core has one.

These are the only additions needed to describe it, and they don't
change anything for the existing hwspinlock users.

Regards,
Gerard
