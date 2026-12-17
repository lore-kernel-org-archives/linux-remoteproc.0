Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527006;
	b=xK2iYWPLMdop6XOoM5H2XM/hka/YUSuWHGIm2tq10bjfWdHnIsRHcOa05DmqsDts4zJf
	 t8942NMHjXnzS4+fG7COOmiOjmM6Dlt2YqW+eoaXcRdgDzLQIfU2PC1IJqswZC0Je/zvN
	 nn/xH6nUWUnrByPewY7Zr3kMwnfFoLNCXL721e7dbjf7Cr+6PjS2k6b09Yx33HWVgKcqx
	 1QAm7vGs5lMRX0PN8qxwew4l82w1g5h1vVmcJInxr/c1ADQoK8DWx5JcousQFEJpRdk+W
	 +trFgYSzgDJhrvIJx4dgT0C+GNB1KVXAOb47gg0PAHo6ijKhLWv9dRm1VDaVH9leVRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527006;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=YMNrwaQAgd+Trpq1/DdNZR54gE6xPZwT6xEef15DeEg=;
	b=2Dzr4iCsBPaEZp3CHZhqKYW/SGFLkzOmu88JJs4lpTZxZDyNwrNyr5o6/oDq2LBGiALu
	 9W+v7h74G1Cmje1iIwI0qZBSA2OHN+nCW5JIXGPQMV93Or9HWTY3Pg21C5R0QEbRamayv
	 Ej/ZAqgn9FOhEwaXGNeHb7A6VJmVR/6yazaCS2HZGaob94roiihaEXP4EV515tGTz3F7l
	 trj/olkgHxb8d9XKYQTU2ojzbrf74DF/MhGI5bECJ5/VyRW5Jle0HuLhg+2E0cDC4xFHw
	 fH5sKhCTw8ugJIuaRXFcL2vQG+8sKACUS32/Wjts+Gq9ohLhOwg9rXInuxJCUKsQOwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Jfy8x2Yk;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 548DE606A6A5
	for <linux-remoteproc@vger.kernel.org>; Thu, 17 Dec 2026 17:03:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 548DE606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Jfy8x2Yk
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b413997581so526578a91.2
        for <linux-remoteproc@vger.kernel.org>; Thu, 17 Dec 2026 09:03:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797527006; x=1798131806; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YMNrwaQAgd+Trpq1/DdNZR54gE6xPZwT6xEef15DeEg=;
        b=Jfy8x2Ykru026IIlRuApArknOAvvKCIgxCQpXJuD4sRNlpv4o9GGkaSFHR8Kf2/s5J
         7CMAyMfC7xABLHrH5NObvk2BAp21DGHTBrEq3jIE0T2VMSo5UZ3bBCkrqNl2NSzL9grY
         jSpDachcBe2HkZXegsD5l0Q5imdlmgqCTA0VWV0VYh+hA0Lqek9KfUzWTX5nVCiP4bLm
         zOCWoYriNVtwZMOh2+bYgSFmjNzyIrvgalmLqSw0lgMv0bdIWHechUSE/two1dHotUKX
         d25il6Aby81xwX2X1+GUpG/QnjfSkefBgZpFFH4hUKy5XJUGxnlugRPzhL1LGXmSZL33
         8NEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527006; x=1798131806;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YMNrwaQAgd+Trpq1/DdNZR54gE6xPZwT6xEef15DeEg=;
        b=TXwdQ6NFEZWR9mpGXoM5dR2xByR5c14FG9h6zCpvdeI1sPRhtvKxz82RRjLuIQ4yhh
         RhRovqUR4oUc20PIFNDmhLIiVinpZVBpBKmw4h8p8kvGjid/aJXDxg8m8IPj3WhdGdSs
         C1veCxMyQUtXZJHqgoKsFyY8qFgDCfvZrNx7ULwK7sKrycJklumd10zMQK+DmG1YImW3
         xjjBPYG1sE1NjPjHE0Z4cOclLlK1Ex3TU7jAJRpm22OyxeWM2g1FdXnL8ZAxJoN12OpR
         ExVA6g4qyneSHZ/QgdFauHdnj0WJmhcmJRu+NP0nFPHhBWO8nEd9GN3ZI8lORQxiPO+I
         rXsA==
X-Forwarded-Encrypted: i=1; AL+hErFUkIhPHBLiZ7ux5keLELB+Gdq8IEtzCNqs6we3EaAldJESbFW0Vfx4m9GXbMWrBe6puyMOZoLNhSL6WBEBZpla@vger.kernel.org
X-Gm-Message-State: AB4q+uFcMBOi/+sAKerNDIvqJP/2kXOuw583Sx/VR3H1n4uRzlyuKbEt
	2qrZZmMEn3FbtxERT1DaqwvRI8MJoqd953SxchSsWmI69nI5O0lMsHOtE9L2WPBdvPM=
X-Gm-Gg: AZFdTZfJE7onEQvznHKmdcmiACDfhtdvzr1o2A0yBfQC43I4tNErJ3Q262DtlghY3FG
	5hPvERIH3umakIUCuz+RLCiM/Zv95B27cj8ALEGx+Zf23H9PsBw3c+npY88a2+RK0coffN/wuWD
	sS1HzvUOLKvNQkdgH/nNWpTjXkDzEOMbdcP6IPFiDBucySqQZ96rYzlNQ5fimVoSRp4MxJfWhhN
	omzJwwPOUJT591/1A6KXe78rcvKDT3fytPmy4GvWGOLC9Yl++5Sr6YWZzKHv2W8jADJlY6nLiyl
	4nVN6OIhGWgoqrIbeUkRKVwwE0exq4LOKJD8ctH3HeJgY689yAFD98tW1gCKIU4kpwI/fd7a+Vd
	xU60Aj5jjL2O72E5i9umd7sV0lNap9ZASRKjpLn0vV5vxeDdU/TduUqGwUsJy6eyCVphvVDQtS3
	WPQdAc3OtfGxNN7uVNnRcoSa5MhmDFmT1F/kxlvRpQRPWRjiPketd1aWUS+D9Ip5Yu0Q1JbfZor
	lXIj5p+ZE8QQSJpuNHnFElFdbP6rJ2y6Q2J+zmm9IK2OhaFUvMUYr28Zmt4n/vRgI/Rk9RBHvqx
	+bHVpq50tlrRpodgiZNvjPwFZ2EEWgSDunecqS5y0jFUcNdchKxhGg==
X-Received: by 2002:a17:90b:5284:b0:3b8:b73b:7338 with SMTP id 98e67ed59e1d1-3b9702562acmr2034698a91.32.1797527005175;
        Thu, 17 Dec 2026 09:03:25 -0800 (PST)
Received: from p14s ([2604:3d09:148c:c800:7411:473e:e9cc:6c79])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc445sm17592294a91.14.2026.12.17.09.03.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:03:24 -0800 (PST)
Date: Thu, 17 Dec 2026 11:03:22 -0600
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: Yonghao Zhang <hyz3367@gmail.com>
Cc: andersson@kernel.org, linux-remoteproc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 4/4] remoteproc: core: Clean up after a failed recovery
Message-ID: <ayQV2u8LbcdD9xGt@p14s>
References: <20261124071409.972-1-hyz3367@gmail.com>
 <20261124071409.972-5-hyz3367@gmail.com>
 <axgjGXH-ZWPKKe7G@p14s>
 <20261216155603.bhmoic3cyswviy37@gmail.com>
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
In-Reply-To: <20261216155603.bhmoic3cyswviy37@gmail.com>

On Wed, Dec 16, 2026 at 11:56:03PM +0800, Yonghao Zhang wrote:
> Hi Mathieu
> 
> Thanks for the review.
> 
> On Tue, Dec 08, 2026 at 09:32:41AM -0600, Mathieu Poirier wrote:
> > On Tue, Nov 24, 2026 at 03:14:09PM +0800, Yonghao Zhang wrote:
> > > Release the resources on the failure paths of rproc_boot_recovery(),
> > > the same way rproc_shutdown() does, and void the power count in
> > > rproc_trigger_recovery() when a failed recovery leaves the processor
> > > offline or detached.
> > > 
> > > Fixes: ba194232edc0 ("remoteproc: Support attach recovery after rproc crash")
> > > Signed-off-by: Yonghao Zhang <hyz3367@gmail.com>
> > > ---
> > >  drivers/remoteproc/remoteproc_core.c | 31 +++++++++++++++++++++++++++-
> > >  1 file changed, 30 insertions(+), 1 deletion(-)
> > > 
> > > diff --git a/drivers/remoteproc/remoteproc_core.c b/drivers/remoteproc/remoteproc_core.c
> > > index 8c3fc85b8f04..3e700c94110d 100644
> > > --- a/drivers/remoteproc/remoteproc_core.c
> > > +++ b/drivers/remoteproc/remoteproc_core.c
> > > @@ -1800,7 +1800,7 @@ static int rproc_boot_recovery(struct rproc *rproc)
> > >  	ret = request_firmware(&firmware_p, rproc->firmware, dev);
> > >  	if (ret < 0) {
> > >  		dev_err(dev, "request_firmware failed: %d\n", ret);
> > > -		return ret;
> > > +		goto clean_up_resources;
> > >  	}
> > >  
> > >  	/* boot the remote processor up again */
> > > @@ -1808,6 +1808,24 @@ static int rproc_boot_recovery(struct rproc *rproc)
> > >  
> > >  	release_firmware(firmware_p);
> > >  
> > > +	if (ret < 0)
> > > +		goto clean_up_resources;
> > > +
> > > +	return 0;
> > > +
> > > +clean_up_resources:
> > > +	/*
> > > +	 * rproc_stop() has already switched the remote processor off;
> > > +	 * release the resources of the boot this recovery was trying to
> > > +	 * restore.
> > > +	 */
> > > +	rproc_resource_cleanup(rproc);
> > > +	/* release HW resources if needed */
> > > +	rproc_unprepare_device(rproc);
> > > +	rproc_disable_iommu(rproc);
> > > +	kfree(rproc->cached_table);
> > > +	rproc->cached_table = NULL;
> > > +	rproc->table_ptr = NULL;
> > 
> > I would rather leave it to users to trigger a shutdown via sysfs/debugfs to
> > recover a remote processor that failed to recover properly.
> > 
> 
> In rproc_boot_recovery(), rproc->state is already set to RPROC_OFFLINE 
> after rproc_stop() suceeds.  And rproc_attach_recovery() is also like that,
> meaning __rproc_detach() sets rproc->state to RPROC_DETACHED, and
> rproc_attach_recovery() cleans up the resources before calling
> rproc_attach().

I took another look at this and agree with you assessment.  Moreover, calling
rproc_resource_cleanup() here makes sense for Arnaud's work on interfacing a
remote processor with a TEE.

> 
> So if request_firmware(), rproc_start(), or rproc_attach() fails after that,
> the user can't shutdown or recover the remote core:
>  - writing "stop" to sysfs state calls __rproc_shutdown(), which returns
>    -EINVAL because state is not RUNNING/ATTACHED/CRASHED (and
>    debugfs has no shutdown entry).
>  - writing "recover" to sysfs (or debugfs) recovery calls
>    rproc_trigger_recovery() , which does nothing because state is not
>    RPROC_CRASHED.
>  - writing "start" to sysfs state calls rproc_boot(), which sees
>    rproc->power > 0 and returns 0 without starting anything.
>  - rproc_del() also calls __rproc_shutdown(rproc, true), which hits the
>    same state check and skips cleanup, leaking the resources.
> 
> And if rproc->state is set to RPROC_CRASHED on failure so the user
> could call rproc_shutdown(), __rproc_shutdown() would call rproc_stop()
> one more time on an already stopped core.
> 
> Given this, would you prefer cleaning up here (similar to
> rproc_attach_recovery()) so the device is cleanly offline and the user
> can write "start" again, or do you have another way in mind to let them
> shut it down from that state?
> 
> > >  	return ret;
> > >  }
> > >  
> > > @@ -1848,6 +1866,17 @@ int rproc_trigger_recovery(struct rproc *rproc)
> > >  	else
> > >  		ret = rproc_boot_recovery(rproc);
> > >  
> > > +	/*
> > > +	 * A failed recovery leaves the remote processor offline or
> > > +	 * detached, where rproc_shutdown() cannot release the power
> > > +	 * references: void them.
> > > +	 */
> > > +	if (ret && (rproc->state == RPROC_OFFLINE ||
> > > +		    rproc->state == RPROC_DETACHED)) {
> > > +		dev_err(dev, "failed to recover %s: %d\n", rproc->name, ret);
> > > +		atomic_set(&rproc->power, 0);
> > 
> > There is a number of failure path in rproc_attach_recovery() and
> > rproc_boot_recovery() that will leave the remote processor in a CRASHED state.
> > 
> > Thanks,
> > Mathieu
> > 
> 
> This condition is equivalent to (ret && rproc->state != RPROC_CRASHED).
> When rproc_stop() or __rproc_detach() fails in rproc_boot_recovery() or
> rproc_attach_recovery(), rproc->state stays RPROC_CRASHED. That is why
> atomic_set(&rproc->power, 0) is only done for RPROC_OFFLINE and
> RPROC_DETACHED: when it is still RPROC_CRASHED, the power count is kept
> so users can still run rproc_shutdown() or recovery.
> 
> The comment in v2 was a bit misleading since it sounded like every
> failed recovery ends up offline or detached, and dev_err() should
> probably be moved outside the state check so it prints for CRASHED
> failures too.

Yes, ->power should be set to 0 when the remote processor is either offline or
detached.  And an error messages should be printed if ret != 0, regardless of
the state.

> 
> Thanks,
> Yonghao
> 
> > > +	}
> > > +
> > >  unlock_mutex:
> > >  	mutex_unlock(&rproc->lock);
> > >  	return ret;
> > > -- 
> > > 2.34.1
> > > 
