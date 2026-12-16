Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436570;
	b=pQxHsjCOFuYOzbKnwjOwGjVqTuXv7TeJRl8znqP5cfjYSPqYBpLfU9SfZDDbAXa2xrpZ
	 Ae1nge2ShABiVavkuiMlu5iO1Ds1dTHmb/JYBplA2ZKGzZd8G3fJC2sEeflj0H3ZAzRRy
	 XWxvaEytsDtQJHjAnRImm5ZRlwPhvwdE3R0KbUYRsYBIBtN+xl3UNWJVkFfvieEV9Ehe5
	 si1e/hQSqiKWn9N6+I30fJxGenG7AfYJqxRYpfnzt4KqiC/BhrOPBqhXcWfGjMfDHmLYJ
	 47GzNrpTdfubNN3SMzv/WybPIHEczTXM0EJ/JGJenm1n3ZUFUMa86KKhDfczpd/l3cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436570;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=7mhk3mrXshr/ys5NdNBfM0tj/zsF7NOJ3bwljjyBp5g=;
	b=USUOu9VNMQvRaNhQH+5MfDufdslzQ71Q0fDMhUnvVqU5N8NXu/AERCFJCbhFWY/pPryw
	 2m6YbPY8FNLgV4OKPZWQ4hfteLTinTwSxm9YJ3XEyewg7rGmDOHaiHz5Q+jYmkIggXp+M
	 fp3nrpiLxbZTuYz+EoAHCmjuY4a2rjgRkyv3ACzxLa+SC+OweSzsNBf+fjv+deQ6G3AL2
	 pHXpvK1Dv/ChTqlt9Qq+VBfk0mRdxLfx83qEp2S4dS/OVDeeElxO7+fHZJsHCOIR0VLUP
	 XU17gOdrCc6DqjBY+02d7UPrU+12QqdIN/z8l8smVFvGy6Ow92BXoh06m2yhayd7v/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oppp0UvB;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E7B8606A33B
	for <linux-remoteproc@vger.kernel.org>; Wed, 16 Dec 2026 15:56:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E7B8606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oppp0UvB
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f037bc348dso15835565ad.0
        for <linux-remoteproc@vger.kernel.org>; Wed, 16 Dec 2026 07:56:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436570; x=1798041370; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7mhk3mrXshr/ys5NdNBfM0tj/zsF7NOJ3bwljjyBp5g=;
        b=Oppp0UvBROQMrS8zrEG+unrypYutIH3Mr13M8g0ig7wP3wa79dc8hmNIchZBZKB8jR
         zbUz8BVZHikuc5ll7IXaD9pyLgnjjLHufVvL+0FUkRACiTdjVp2BU8++rH1rfVfs9ggT
         92lvtUuLvKwzI3al25lumlTjUm+Fbg3cs+hoQ6Wh+lJPvHX9t9suhI6pKbe6ZCdX173I
         23ZdYxz9KFcFAQ3EY10Rl7fR6sfnlhKJUVi4XEJ8G9jKNWPvJE+y3kG33hPNQQ1G6DQZ
         CRqMoXipckkD8AxVqWc7nIYteLye2i6z+6zs2TXfr5H7ARv0YSD3oW11CLAQMvcTgXTD
         ofZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436570; x=1798041370;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7mhk3mrXshr/ys5NdNBfM0tj/zsF7NOJ3bwljjyBp5g=;
        b=TAViMLFMucVn+5IFCyoXcdRChWIKDysCq1YqXDG+CNJn6RXQQnVbvd7s6ixa7fDSWf
         DK8AAozET8IT6Lm9y79VYQ3yeQxJu8yZkmYQV5oUcqY3SzltXRkZGQovsD+46pbWCVl2
         FPSGVVgu8obWpeEA7tr4KGGQZGKaqT+3jkG0kumH0zmBgA4J8JCBCCMFT5050KHq9DEY
         2ClMIj9c5R6ZFSSjNfne4woXHMuukFkZbCurXfJ0sDR1X7c8sP0EP1BMU5vgWWhHSL5O
         8BNZQDGN2Kl514ZRlPGrk78RxEdu9hzbbG+OiSbFYE5BgJnqN2FS3duQTLp2CASAWWdF
         e4hQ==
X-Forwarded-Encrypted: i=1; AL+hErF/jUcXwMNuSipgpZ8zL8XS69gqSvJYPw99meBYswTEbMD7+map1uHhaeEsuFwZcSyieZiSoNCZXKwUQSSuAAxh@vger.kernel.org
X-Gm-Message-State: AB4q+uGmbLpe5d2XkXjXurdCQmlpadVxCeBjC6ACbb5PLG6iTh1FouDU
	FNtBj7jiq6LGmiGDMwHXZX9ip9LKJRMQdVvUQ517LnutQgdLKt+Z1aPh/nCq839+RC0=
X-Gm-Gg: AZFdTZeWnkkiPaMdz1NBwXRSc6R/lDcQzMhXRRlEQLy3LW4t8pXPqJ1ki+O6dt/pU6Q
	FULJ/Nedu5TI8/aBd8jK2kiZ3dFU/L+uRJZZrLyQmaLEyjjbKs8nJzgZVSfXwhehkA1vaIkoU4f
	jCzjvvOJvqxzlmYd65gpKR/D0cpsJ9X1TVJLEv7pRbwzVFqiUuhFG/IH2ecrUm2CHUUkDQDZ5+p
	RYcxo9OIOWd82gcgcgdPVASkoXd5TRk0A3NtY202oYh0UyqEvEi46gAbbfvoahmVsym0M1quYoY
	GoGUd+AE7Uzk/Dh7YGSGcA3qUnjgYjfIVbeuZ7vqRZUrPwLA8lehVLwn8CurtvaznkhIyrr+k1w
	7tgYbiu/ELYKoZeKRx0ro6P+IpWNk03pcqd31n7ZfmaaR/JeIAvMk8WP5kLOwit2oLczBJ8mVjR
	f6Ah+RKwFshjmzakeiDj8nHfajrUsDDp5BId6NhjvrDfuzruZQ+x0aaOE6HJOrA49wM1ZIQdxgf
	+eBCf/sY6sHoljf7XjKP7IeBrBv90bHqXLJZHCcC06JLP7at1vyHrnOEGQvmNPifde5j1hGwBwP
	s+IFFo//3neKQZq4VzwGebo0KAfBIMdXONOTEbkIzpvN
X-Received: by 2002:a17:903:1b26:b0:2f0:8799:415f with SMTP id d9443c01a7336-2f51ff920cemr33154415ad.44.1797436569039;
        Wed, 16 Dec 2026 07:56:09 -0800 (PST)
Received: from gmail.com ([183.12.113.150])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9ca1dsm51614875ad.46.2026.12.16.07.56.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:56:08 -0800 (PST)
Date: Wed, 16 Dec 2026 23:56:03 +0800
From: Yonghao Zhang <hyz3367@gmail.com>
To: Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: andersson@kernel.org, linux-remoteproc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 4/4] remoteproc: core: Clean up after a failed recovery
Message-ID: <20261216155603.bhmoic3cyswviy37@gmail.com>
References: <20261124071409.972-1-hyz3367@gmail.com>
 <20261124071409.972-5-hyz3367@gmail.com>
 <axgjGXH-ZWPKKe7G@p14s>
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
In-Reply-To: <axgjGXH-ZWPKKe7G@p14s>

Hi Mathieu

Thanks for the review.

On Tue, Dec 08, 2026 at 09:32:41AM -0600, Mathieu Poirier wrote:
> On Tue, Nov 24, 2026 at 03:14:09PM +0800, Yonghao Zhang wrote:
> > Release the resources on the failure paths of rproc_boot_recovery(),
> > the same way rproc_shutdown() does, and void the power count in
> > rproc_trigger_recovery() when a failed recovery leaves the processor
> > offline or detached.
> > 
> > Fixes: ba194232edc0 ("remoteproc: Support attach recovery after rproc crash")
> > Signed-off-by: Yonghao Zhang <hyz3367@gmail.com>
> > ---
> >  drivers/remoteproc/remoteproc_core.c | 31 +++++++++++++++++++++++++++-
> >  1 file changed, 30 insertions(+), 1 deletion(-)
> > 
> > diff --git a/drivers/remoteproc/remoteproc_core.c b/drivers/remoteproc/remoteproc_core.c
> > index 8c3fc85b8f04..3e700c94110d 100644
> > --- a/drivers/remoteproc/remoteproc_core.c
> > +++ b/drivers/remoteproc/remoteproc_core.c
> > @@ -1800,7 +1800,7 @@ static int rproc_boot_recovery(struct rproc *rproc)
> >  	ret = request_firmware(&firmware_p, rproc->firmware, dev);
> >  	if (ret < 0) {
> >  		dev_err(dev, "request_firmware failed: %d\n", ret);
> > -		return ret;
> > +		goto clean_up_resources;
> >  	}
> >  
> >  	/* boot the remote processor up again */
> > @@ -1808,6 +1808,24 @@ static int rproc_boot_recovery(struct rproc *rproc)
> >  
> >  	release_firmware(firmware_p);
> >  
> > +	if (ret < 0)
> > +		goto clean_up_resources;
> > +
> > +	return 0;
> > +
> > +clean_up_resources:
> > +	/*
> > +	 * rproc_stop() has already switched the remote processor off;
> > +	 * release the resources of the boot this recovery was trying to
> > +	 * restore.
> > +	 */
> > +	rproc_resource_cleanup(rproc);
> > +	/* release HW resources if needed */
> > +	rproc_unprepare_device(rproc);
> > +	rproc_disable_iommu(rproc);
> > +	kfree(rproc->cached_table);
> > +	rproc->cached_table = NULL;
> > +	rproc->table_ptr = NULL;
> 
> I would rather leave it to users to trigger a shutdown via sysfs/debugfs to
> recover a remote processor that failed to recover properly.
> 

In rproc_boot_recovery(), rproc->state is already set to RPROC_OFFLINE 
after rproc_stop() suceeds.  And rproc_attach_recovery() is also like that,
meaning __rproc_detach() sets rproc->state to RPROC_DETACHED, and
rproc_attach_recovery() cleans up the resources before calling
rproc_attach().

So if request_firmware(), rproc_start(), or rproc_attach() fails after that,
the user can't shutdown or recover the remote core:
 - writing "stop" to sysfs state calls __rproc_shutdown(), which returns
   -EINVAL because state is not RUNNING/ATTACHED/CRASHED (and
   debugfs has no shutdown entry).
 - writing "recover" to sysfs (or debugfs) recovery calls
   rproc_trigger_recovery() , which does nothing because state is not
   RPROC_CRASHED.
 - writing "start" to sysfs state calls rproc_boot(), which sees
   rproc->power > 0 and returns 0 without starting anything.
 - rproc_del() also calls __rproc_shutdown(rproc, true), which hits the
   same state check and skips cleanup, leaking the resources.

And if rproc->state is set to RPROC_CRASHED on failure so the user
could call rproc_shutdown(), __rproc_shutdown() would call rproc_stop()
one more time on an already stopped core.

Given this, would you prefer cleaning up here (similar to
rproc_attach_recovery()) so the device is cleanly offline and the user
can write "start" again, or do you have another way in mind to let them
shut it down from that state?

> >  	return ret;
> >  }
> >  
> > @@ -1848,6 +1866,17 @@ int rproc_trigger_recovery(struct rproc *rproc)
> >  	else
> >  		ret = rproc_boot_recovery(rproc);
> >  
> > +	/*
> > +	 * A failed recovery leaves the remote processor offline or
> > +	 * detached, where rproc_shutdown() cannot release the power
> > +	 * references: void them.
> > +	 */
> > +	if (ret && (rproc->state == RPROC_OFFLINE ||
> > +		    rproc->state == RPROC_DETACHED)) {
> > +		dev_err(dev, "failed to recover %s: %d\n", rproc->name, ret);
> > +		atomic_set(&rproc->power, 0);
> 
> There is a number of failure path in rproc_attach_recovery() and
> rproc_boot_recovery() that will leave the remote processor in a CRASHED state.
> 
> Thanks,
> Mathieu
> 

This condition is equivalent to (ret && rproc->state != RPROC_CRASHED).
When rproc_stop() or __rproc_detach() fails in rproc_boot_recovery() or
rproc_attach_recovery(), rproc->state stays RPROC_CRASHED. That is why
atomic_set(&rproc->power, 0) is only done for RPROC_OFFLINE and
RPROC_DETACHED: when it is still RPROC_CRASHED, the power count is kept
so users can still run rproc_shutdown() or recovery.

The comment in v2 was a bit misleading since it sounded like every
failed recovery ends up offline or detached, and dev_err() should
probably be moved outside the state check so it prints for CRASHED
failures too.

Thanks,
Yonghao

> > +	}
> > +
> >  unlock_mutex:
> >  	mutex_unlock(&rproc->lock);
> >  	return ret;
> > -- 
> > 2.34.1
> > 
