Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890657;
	b=4LvdWrrsB0TZtrBmAyOdGl41+SQPe7SzOVngSYYqZBDBD9JCElttdibp87Fsvmh/Kn9T
	 81lo3NpkIyhjJeLJClU8+2EZCwXalf0fbdw2ueHqV7/bA0i68MSq5en+FbOV9KBiGXU99
	 PPqREOSWvKIaf0ZpwPv0bsuG+Xmww603Ng/7Z7+D+2TsgSqYQm+v7M3fIXhqPnTLz2a4F
	 8bBwiNUQlwYaUpvYBnL/1MOOetvEw8SEB5CFBBtxB1mCEfw8lYWKvH1bRLOH0PYKKa7NV
	 0NaBUUc6iGKRYgPedsV1QshHuf6Xv26pyOurS6Wo3+y/yu938WXq256VSruIGKkdnSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890657;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META;
	bh=dgT2LFrr60o8E/tivxypF2Ga9bTLwJEigquw3TZAubk=;
	b=unRbKOPcobhmq5yGrPmbb6P8QeKis94e1QiO4Gm6RV83OEXHEWSRrCMXZXFcJ1Oqh3MY
	 d5AWNLbOowkQy4p/isSEslSjkku6xBSgX0CNyt0QtkJlqCwtYJgxvvADMaDps29ggcdaX
	 TuJNxDqGbRE5dTBsd52xcPJT/V6vtAUVzPFEiqqL9t7VLavjfPLUQTzO1vC2AewGhIqLO
	 lEGaLSTuyfhvHv6XWAde1QE6FC+Afl0XtuYWqdx/bKNTYRMJVA1IgCuCQZg1Y7vwHNeky
	 Gu3uneSZfWn3Irz3BAOan8HK61JvGBdo5RE3ZrB6HZo4AukOQqqq/QuBpAE2pzddk4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b="nw/R6Gdh";
	arc=none smtp.remote-ip=80.241.56.172
Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org [80.241.56.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AB02606A31A;
	Thu, 10 Dec 2026 08:17:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AB02606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=nw/R6Gdh
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4jlQYS61llzMm0Y;
	Thu, 10 Dec 2026 09:17:32 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1796890652;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dgT2LFrr60o8E/tivxypF2Ga9bTLwJEigquw3TZAubk=;
	b=nw/R6GdhACWnoQ8Z9GIzpBoZl9TCQ/ECVi3LLVx0V4fBdHJ/xXdTXU2j+eVxlyhxwmzyrA
	XYBUOJHIdctX1zmqMryZpF+tQSqfW5vXn5tagquqGr1obdUXsujF1e1dtGm2CL/3eYaIAI
	xzOJVW5cyGMuHDb9hkA4gqLFlVDEyC4ECX+OlQdW+as24BhIRmAMaho2MZTIsWbCIC/bX5
	4wzmlPLxR/0WfOl9PZSkpAJLkosIoidBHhWgbEClwcsZWXKIdO0tqPlD2Fo3G5jIueA0+U
	g3yOyxrtwcDhLlxdrBL5WC99lVfkuDJhWANHpDTeEmFV48dNRFJ7lxXdGvQxsA==
Message-ID: <1d1fcbde-37a8-4ce2-8284-2e3d2e845282@mailbox.org>
Date: Thu, 10 Dec 2026 08:45:33 +0100
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: R-Car V4H remoteproc and RPMsg support
To: =?UTF-8?B?TMOqIFZp4buHdCDEkOG7qWM=?= <levietduc0712@gmail.com>
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>,
 Mathieu Poirier <mathieu.poirier@linaro.org>,
 linux-renesas-soc@vger.kernel.org, geert+renesas@glider.be,
 linux-remoteproc@vger.kernel.org
References: <CAFQZb6JXZPg3Ku2y5bKPFfJRD+qdR7Th5sUa01+t6FB41mYRuA@mail.gmail.com>
 <CANLsYky79gbFQ0Ogf6fN_7zZjN6grgvTWXprBW_y4N8LLgofSQ@mail.gmail.com>
 <axGVGtUN8744vafx@ninjato> <08d4990b-6d58-4755-87c3-0ca68f133657@mailbox.org>
 <CAFQZb6L4=RTWsrjniYhbtEp84-XdQenTD5JaTNf-1TwZ6osYpw@mail.gmail.com>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <CAFQZb6L4=RTWsrjniYhbtEp84-XdQenTD5JaTNf-1TwZ6osYpw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-MBO-RS-ID: 6efd0205cf9400c68b7
X-MBO-RS-META: xtg66uba8xhdtwyshdz3jdeiyaqgemsy

On 12/6/26 2:54 AM, Lê Việt Đức wrote:

Hello Duc Le,

> Thanks for the clarification. That matches the approach I have been
> using on Sparrow Hawk, where the R52 firmware is started from U-Boot
> and Linux attaches to it.
> 
> Thanks also to Mathieu and Wolfram for the feedback.
> 
> Before proceeding further, I'd like to check whether there is any
> ongoing or planned work on Linux remoteproc support for V4H,
> particularly on the attach side.

Not from my side.

> So far, I have successfully validated attach-mode operation with RPMsg
> communication on Sparrow Hawk.
> 
> I have also experimented with a cooperative parking mechanism that
> allows Linux to replace and restart the R52 firmware without stopping
> the core at the hardware level. This approach has also been
> successfully tested on the board.
Could you please elaborate on this mechanism a bit ?

Thank you for your help !

-- 
Best regards,
Marek Vasut
