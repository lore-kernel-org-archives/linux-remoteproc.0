Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436748;
	b=xUE4SZGKFKoea9nMuC5phL2SpcTolx/P75chForU8UNzvGjbGJg69PHagXOyN6RvBH62
	 o75Vprsvjt7TeVRY1/L7C6xbWQLWVl4RuIAJ2kS5SC7u1ZkoIRStHawZVifxbY0M2nwWF
	 mGYxnQ7QYNW9J1GG6IFfOAV7yb5VNqmEjjoHcaeQtnPk968KaM4RhUSVYum0llZ8OFZUK
	 lL68PeHibXN9AOemxyV7EtWpscKijcqnh0IqimUS+76+vWiOOjB2vceAurduf+7HRv2TG
	 QP2q6rZXq0BMQmeH7/adpruAMc0Y30aBu1LSyvKL1QqTjWlYGhw7olJ67mPCBnyuPxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436748;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=88N4mDWW5+82u02Tmvl7OYFrJzScNLbPR9BlD3yVZ4A=;
	b=fGa1d97WZFc7QFUXAPFVrkxesc50GV9C/q+tCYLs91PG9LKr5O3Kz1AoxPFptN4C+BhJ
	 vCGLd2qjdq09/T3Jo6GuqzcG1xfDtzSvZdJkCIAq/t015wmxT5VyETG52RXSa2aR8T0nW
	 8XKymCen9FtzWdkasmCIBaJPN6HJVebIgdhFH6FoaNlXBt7sFRnWQ38Tnc/v3ou4Ev9iT
	 FD/VVZF0wXHLLLikk45zV3i1MPO2H8/BqfnThP8Mp6rATYNS6byTeZEgBR+SgnjDSrDnV
	 fNxZ5MdcXGY2jGfGfFzecRTndNJR9ZSsGO0can1sMULFc2I6Qh5XDreLrQXRTiVnUHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QvyoaE3l;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73F0D606A321
	for <linux-remoteproc@vger.kernel.org>; Wed, 16 Dec 2026 15:59:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73F0D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QvyoaE3l
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce1a838a5b6so1008686a12.1
        for <linux-remoteproc@vger.kernel.org>; Wed, 16 Dec 2026 07:59:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436748; x=1798041548; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=88N4mDWW5+82u02Tmvl7OYFrJzScNLbPR9BlD3yVZ4A=;
        b=QvyoaE3lhC5cyIHrfdhzKLBRCO5RUqPhTENHe+3CDOwzKuA8pta5etoPtrJXMSzLkH
         oqCceYJtX0olPJPjaPDsbVwXCBMZwDdOVhN7VAKfoN7jBQZE8Wrx8HdY6sVRrUxQw19y
         FpZ+Za12pixJjnuiIBiYGML1vEBHPz8QA3ZSaRPZWB/uGxBZIdDqigKfPF/Rh3CLLTGT
         6jBH7Y2ZfQgwqUevSQ4ODthDw3TFh9RFU3NdW2st8oc3g+nifFOVFQGTMdQzVV2SkPbT
         0eRecj8siFlPVor6vzrE8uGE/BaijfGEaQVH373bcfJHxQAiFZLDiaVEYVEhRZZj02e+
         fycw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436748; x=1798041548;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=88N4mDWW5+82u02Tmvl7OYFrJzScNLbPR9BlD3yVZ4A=;
        b=NlXIWa5HeCbESzic5qqgFqSeorhzcCv6Ms7dioHhWFVVWHYbrsIKaynvIgGdf8SAJx
         7PYuwS/BAhEaEi0hl+EvDDDtVdPyyBGu7142WF/XNSbCh9BoYP2Fpvkhe95T0EpNupIH
         fNsNL4FgEtEHC+PRc3sWzxHq4iE3l9gECgBGeLdfB0vgRwXj59Ohbt4Q8GJVJGxrTTPJ
         PPS5pZno04HqSmW8HqGBu2r8I3/KmSS3fL4aoGnFOkUGdupQkLxbs2dDpja+7Awtq/4l
         jdHd/3EBJbcBOcm4S7f5RUTRAaUPhIsyW79VcrYRc8pUKJ9U+CG14LRwv0UyeoKY3BgT
         dprA==
X-Forwarded-Encrypted: i=1; AL+hErGhwZWa6hAudxITMIqsidreWs28KTtV17mNrLE/dHdK7h1PBho5OjfEPWWrTtcy/+aqsoX1oKhlOgIn+Eh565KD@vger.kernel.org
X-Gm-Message-State: AB4q+uFMukSmjhDPPOkp67LGMwnrJ9pmVOwYj1/tX0YkQ5w2CCr6nU2O
	jiJ9QAt4pqET2rrGDjV6v52orWM/N4+m/nROlnbaZKS5auZj410u8AQn
X-Gm-Gg: AZFdTZc33iA8MrQGcf3bXMt9bC9W81gm5lwoAEwZ9m/js+RuMAXLGuUkqxJJX79iaOx
	xhmq4ZjjQZl5oYTPeeKI3XMkwqRKx6U/SDVSnm31Aa8GRrSK8jzLCGky3i82wjToVHOB+kUoDEo
	OODEpEVhdvHyRWnVev/J/FRrCao5LEdgV9S56lQi50Xi/wgzmir/bAqBKDJM0EyqtFjIFfx64PR
	2mY3vnzeA2L83zfwUtxG8v6J3KJcYLwZ0EdMXKTQdWIClTgH2/SOF5e/d3+LWCBXyvYHoV8Zh4c
	uSdOgDs/9mgJoHmsTJub/xfxv1NAwuvXSB/3Aitt8Zbe5ABub/hrbvC/RSOfSv2S8g3o5tn4cg5
	7wIpT9kdM+oh34dIHnc6c0TSJfC4zIrSDeosmnZyRrKLrCDd7QexzLPp7nYK3DluOUM41bPCOgj
	Io/HrHDfZio5hpv05LlzY9s0k7F46EE3bLgc/irrHKE6ZO5sa+99ueS2P05QUGQd/D6IjyS8RQe
	2Dv7PnG6uMtq6PtU3jUqs8Y/4c9k5rF7JWzbL+NtYkPOZ5bfiBEO43f3u28xy/LXQ66s24O7sOr
	a1dZ822FVWxZeFrlXdtpoadBE0kCvc23sN/6f4pE5zHV
X-Received: by 2002:a17:90b:2803:b0:3b4:ab19:ae09 with SMTP id 98e67ed59e1d1-3b9461b86c2mr2366684a91.52.1797436747327;
        Wed, 16 Dec 2026 07:59:07 -0800 (PST)
Received: from gmail.com ([183.12.113.150])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9457f8b5esm3342198a91.0.2026.12.16.07.59.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:59:06 -0800 (PST)
Date: Wed, 16 Dec 2026 23:59:01 +0800
From: Yonghao Zhang <hyz3367@gmail.com>
To: Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: andersson@kernel.org, linux-remoteproc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 3/4] remoteproc: core: Guard against a missing stop()
 in the attach unwind
Message-ID: <20261216155901.auukcprdeor44545@gmail.com>
References: <20261124071409.972-1-hyz3367@gmail.com>
 <20261124071409.972-4-hyz3367@gmail.com>
 <axgdukNX2yZ5cVt0@p14s>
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
In-Reply-To: <axgdukNX2yZ5cVt0@p14s>

On Tue, Dec 08, 2026 at 09:09:46AM -0600, Mathieu Poirier wrote:
> On Tue, Nov 24, 2026 at 03:14:08PM +0800, Yonghao Zhang wrote:
> > When the subdevice registration fails after a successful ops->attach(),
> > __rproc_attach() unrolls with an unconditional ops->stop() call: an
> > implementation without stop() turns that error path into a NULL
> > dereference.
> > 
> > An attach-only implementation, such as commit 1168af40b1ad ("remoteproc:
> > k3-r5: Add support for IPC-only mode for all R5Fs"), has no stop() and
> > can reach that path.  Skip the rollback call when there is no stop():
> > with nothing to roll the attach back with, the processor stays running
> > and the failure is reported by the attach attempt itself.
> > 
> > Fixes: d848a4819d85 ("remoteproc: Introducing function rproc_attach()")
> > Signed-off-by: Yonghao Zhang <hyz3367@gmail.com>
> > ---
> >  drivers/remoteproc/remoteproc_core.c | 5 ++++-
> >  1 file changed, 4 insertions(+), 1 deletion(-)
> > 
> > diff --git a/drivers/remoteproc/remoteproc_core.c b/drivers/remoteproc/remoteproc_core.c
> > index e44b45510b4e..8c3fc85b8f04 100644
> > --- a/drivers/remoteproc/remoteproc_core.c
> > +++ b/drivers/remoteproc/remoteproc_core.c
> > @@ -1357,7 +1357,10 @@ static int __rproc_attach(struct rproc *rproc)
> >  	if (ret) {
> >  		dev_err(dev, "failed to probe subdevices for %s: %d\n",
> >  			rproc->name, ret);
> > -		goto stop_rproc;
> > +		if (rproc->ops->stop)
> > +			goto stop_rproc;
> > +		dev_err(dev, "can't roll %s back: no stop()\n", rproc->name);
> 
> Please remove this error message.
>

OK, I will remove it in patch v3.

> > +		goto unprepare_subdevices;
> >  	}
> >  
> >  	rproc->state = RPROC_ATTACHED;
> > -- 
> > 2.34.1
> > 
