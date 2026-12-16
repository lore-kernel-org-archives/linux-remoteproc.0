Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417688;
	b=R5OwYd/z5GZUO9RWWLdPx3BCAZ/sfMcYK+Bl944d8D9gsk1mxzDzpjrthOq7Yn4hup8o
	 lttfPNFB5uD7vUC9KCPgKgts5MyoW1yy6F2Yxe1YNLJANBjaJGRALG08Gt9QeFWlLWa67
	 +99kolzKgyxuGsZX4ePDMV+xdkBdcQ+fLo/nXAtKr6ZHR1CosnzMsmu65xTBf4Ez1vvLd
	 sLesUEVBTpxSo9XCEoNG8FHKZmRjp1rtZmrYYRrUNYh1V/JfiqrPUWR4LbxmKZz3CUK9y
	 YPZQBuU8hsh82sciYAqJS3qyGr9A+bAEFLBdw45pQwy8B2ovJgUwB86h7hHCLiP8BQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417688;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=FvTPmdBZHbE6CRHmDiqICp/LKizlmwXaQXilUNXQAH4=;
	b=j4c72hYsfyzADnApfBaL5cRsJnCs4K7BhNyXex/Gr+RW5VX+EuXhhPFECqCT2EfbaRr/
	 L+QehUn348OQuld7rB175LDefAj/EUzTb4hxeYsLErZvVfHUSHS6Zb+LMglZCT9UK9K1p
	 PUcLFfGuRrmXp81YUbotveqZycAc5bA75TAUAH3T0nm8xw1JYQge0pwPACuXaI8dWz57p
	 YLFzmOCvp9XiXe8OMu2CUxWg2jbWsghyufkH1ranCZVk8/PfOZrv24wbdjlrz+XuyvAxg
	 rYlD3CEZDlkFxUuaj5HAqv5YD2JoS6YgP+cSPnwCrUqiLrhi7f5E3nY9V/LcBxiudlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=QXXImvVz;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E347F606A320
	for <linux-remoteproc@vger.kernel.org>; Wed, 16 Dec 2026 10:41:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E347F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=QXXImvVz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=FvTP
	mdBZHbE6CRHmDiqICp/LKizlmwXaQXilUNXQAH4=; b=QXXImvVzE+DytcHFhMAv
	jnDlkmdZUUgNvPu4xvKTW7ir7PCtx4xfNhqS1bUEuQHih0eSJRVAU1bYizi7WsWF
	KX+xTl83L2JjE3Ce+qtrfeTKnlQMckc7BDRSECUt9BdyHuCRS53WfwqX6ydPDea5
	uERV0Hs9pfaSM7vwfV5Q/yUFZ/9VqZP5Yn/WSbIcMKgiiLkYJbqi74kMtE5e48wM
	xwQs0CBMKIyqsLP7JaFWudDYD2tc80cKyr/RMpZx7bJS9s8cZjeR2eIa0WmWn+sa
	o92aDLQ3yf4aB5OszgNZ+ifbe8fYcSToORj+R2zkKXPoKZ4r3DqTxIFKPdl86sGG
	Aw==
Received: (qmail 1009504 invoked from network); 16 Dec 2026 11:41:25 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 16 Dec 2026 11:41:25 +0100
X-UD-Smtp-Session: l3s3148p1@21Kp6r1iSIsujnvj
Date: Wed, 16 Dec 2026 11:41:25 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: =?utf-8?B?TMOqIFZp4buHdCDEkOG7qWM=?= <levietduc0712@gmail.com>
Cc: Marek Vasut <marek.vasut@mailbox.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	linux-renesas-soc@vger.kernel.org, geert+renesas@glider.be,
	linux-remoteproc@vger.kernel.org
Subject: Re: R-Car V4H remoteproc and RPMsg support
Message-ID: <ayJq1bgU1gglT0aR@shikoro>
References: <CANLsYky79gbFQ0Ogf6fN_7zZjN6grgvTWXprBW_y4N8LLgofSQ@mail.gmail.com>
 <axGVGtUN8744vafx@ninjato>
 <08d4990b-6d58-4755-87c3-0ca68f133657@mailbox.org>
 <CAFQZb6L4=RTWsrjniYhbtEp84-XdQenTD5JaTNf-1TwZ6osYpw@mail.gmail.com>
 <1d1fcbde-37a8-4ce2-8284-2e3d2e845282@mailbox.org>
 <CAFQZb6LixZ3MLMB=opjQnsKs14q2bh3UdKXTeUw0LrByjqqoHg@mail.gmail.com>
 <ec1ab266-672d-4400-91ed-d1b0e879f7be@mailbox.org>
 <CAFQZb6KisxmLH=TdO3UDGj6R819tTOKzpEucRoC7vomUEjhDaQ@mail.gmail.com>
 <08dba4ed-2e7c-445e-b703-1c07c9e13d80@mailbox.org>
 <CAFQZb6Je8QqJqWJzMLg+tVCZ9xof9MXV5FsAv16y_82XCBQMqg@mail.gmail.com>
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAFQZb6Je8QqJqWJzMLg+tVCZ9xof9MXV5FsAv16y_82XCBQMqg@mail.gmail.com>


> Regarding MFIS, the issue is that Linux and the CR cores share the
> same write-protection mechanism. A protected register write requires
> an authorization write followed by the actual register write.

Yes, this is sadly cumbersome. Later MFIS revisions seem to be better.

> I'm using the Bakery lock to serialize this sequence across
> processors, including the readback before releasing the lock. On the
> CR side, the lock is managed by EL2 rather than Zephyr.

"the Bakery lock"? Is that one you implemented or is there a hardware
based one?

> This works in my tests, but I'm not sure how to establish which
> firmware components may use the shared write-protection mechanism.
> 
> Wolfram, do you have any thoughts on this?

My idea was to define a contract between all components that one HW
spinlock is used to serialize the write-protection mechanism. Getting a
HW lock requires only a read, so I thought this should work. For U-Boot
and Linux, the special lock should be described in DT. For earlier
components, well, you just pray they keep the contract :/

I never had the time to implement something in this direction, though.
So, I am very excited to see you working on this!

