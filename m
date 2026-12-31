Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798724326;
	b=HVlZCgRQi2uZc7ghjneVoN9/C4KLnZ3lPLPTfPCnmvZm+ZsyOFgNhsCOQL0Y2rN6IuFy
	 AIk4kqxC+WRPLGbnBcL9hatbMpTkJhLegRcl9KjzLg6zDn8gc3lVhpVuQQdRcAiCDH/lU
	 8LpoLkvyu6b907+uSSVEtWHEFCwetS0RKOzy7siLVZgpD2YiI87b79RKf9x7eDE7odid5
	 5RpsEHkmH/Z5TnrHWHZDuB4HcCmo54RT7tELu+KebEZlyMc0E1W/4xQdXe3nR7fqzNfwR
	 JDc30p32i+JQc2aWRaFXK353/j81icdV/IFpyPmgFW7RCF+qXuVSYE1fJWKANaPrzpQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798724326;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=AdndTM68ob6rJi2mz8yABKRLylZgjdHzJwF9AdkfCng=;
	b=0YuL+kSS7NYZmbWuHCJWRwBfJY8OZQteC6uO6lPwLJXpECGVBaR1PhV9WwJucUluFh5O
	 hD1H8+glFMbU4a+AM3oyum8Ff6KtwiKS6QVfoVfRSI0ziYGZ1JGwKRWjSb9hddRtlqN/H
	 vfpLofwRr/DVRVE1IJylC/QqspmhuuAWr4cpJnokJ9LuEAwHoDRxYdcPm6rCeX9nK7eP1
	 ataxl/MhN9rXI4axeLe+CEp7g3l3ypRMLSp93esD3G42ivXexpFfyBLsDbCbetxH2rAZB
	 Ib50MJAiHKsrMdQaBHnlpKydmf/+q6Tm78RueF4Ofb7UTQ9vabLfHDXzXBrCfjUKLbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VnVv54Wh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C101E606A683
	for <linux-remoteproc@vger.kernel.org>; Thu, 31 Dec 2026 13:38:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C101E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VnVv54Wh
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8ba89ef6792so8764397b3.1
        for <linux-remoteproc@vger.kernel.org>; Thu, 31 Dec 2026 05:38:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798724325; cv=none;
        d=google.com; s=arc-20260327;
        b=H8GTuTQ4+wbz480XCYlsvnFVkC5c3j/ACqcbMDt3g3I+dtmIGIyLxlb4dRiTPwL6bb
         +TWVTrxKbWGlZwhsPL64wgJ4REGxxkUuz6HUq8Wxr8tMA95LCfd/mRreaIAkEXdu2LQR
         xeuS/HVirmyDc/qveFAbq8sGoE4lMAQhd3oKkMy9w9FXBvvtbphmsniEcm60Z/PDItr/
         ItbQF/cT3FmTQvTmGsd8wQyf+ZDCcRToohChn8rex5Nj7uwiFt905TDJY2iozGNc3RSj
         LchsoIDIBkC9CNbSM9rChqpVZVddhKXxW9/o/YqX8ZuJLBfYdyd5r5a1VmxxfYhGI5LN
         5Yvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=AdndTM68ob6rJi2mz8yABKRLylZgjdHzJwF9AdkfCng=;
        fh=ff2lEuM8JM4O+E3On9LJhk3UKtxCACLalCb7YSq82ZU=;
        b=E5ltFfBqKaQq+JGtLsEr/SjRJZVG89gaikRI8qm45SOPzErIyk0pACU5qp9GTmaLzS
         Zn+bFwmLcbJizcwgRdWPoZ9dFDz7s1IONwum0C28nVpAGTawBGXVAFQAK7q2LylfIIBG
         LlEW9/zb3RxhqO3iz3RYTYoYGbirJz7/TXSLDyAkBQArgaPMWXwBubsArUilO6oPjnpK
         BsL5c+6C6EXQ890IPfmgBWBWs5ZHw7mbNNH+XrEO9jK1jsSVAgS/Udoqo22Ym8eLUKak
         /YWOo2Or3vRUiKeQVryXSm7ToCK8I+FbaVRTJapHb/AvDznonvknQWoEtnJywrCFXlhM
         CUHg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798724325; x=1799329125; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AdndTM68ob6rJi2mz8yABKRLylZgjdHzJwF9AdkfCng=;
        b=VnVv54Wh7EiE+dZVFiR8Fc+mPx4RXGjegVs/CrEIjWnF69jSTitK7JPyY80SNDhdc7
         ualX3eMQC/sG4TuaYM6XSS9oQDXlChfHmPwuIEoWQ8x/B1Wa/RY9GldbikGCNdCDtMIa
         PDL09SDX35uoSsWbULH1QjspA7ht5R/hhHeHiuOjexb9Rdslm2ZO+ZNFCB3nkg0uhY4L
         H8Lm36Cwd4qUQ/Ka7oqtT//ig/ZxBYj3+4mKZ+UuXhr4mjRy/PSXrfTuRO1KPHDKW62c
         DilcUkSn7KuJf7rXE4hxJ1lL3qSHR0DKdXIYtyIibLsTdtTWyt26Utz6EA6oKqQQAs/c
         OSBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798724325; x=1799329125;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AdndTM68ob6rJi2mz8yABKRLylZgjdHzJwF9AdkfCng=;
        b=raw+q9fl/AU/8AVg3Hl2ZfkXtARVuTuTjNtwkYi7vY//jOkRgB4slVYCMq6D346xJl
         NsBhG5V1JmtTpQZzORPN581+3O9ma4vzW9efmosWR9VatQ7BFA+B0XDwnlAajxMzK0AR
         4cbeTyFjCetVOxiBMH51T9j1gw4I25XP13SoXT7OTGSU5bAtxXUyeny7BV88wBGmH3Wp
         H0ftum9NPEuzEFHXttjStAVCB5CeEJkSVN/fWxXYdQ5mIk5rW1jLKKB/gqxBXo6kH4XL
         YXJgaSiGsqISlqd1ZxO3epzVbZnP8d612uzmCCm03AEG9v4JG3QZvU6l4zG+xN5+tAZK
         A5bQ==
X-Forwarded-Encrypted: i=1; AL+hErELTYfvqlsfT5slQ03GgDC/eZ7kBj6cWkJIB/w7hWddCCvKv2ULdJTltD1lBV+dyvbxCqlzppT+gCMTexmAoLKd@vger.kernel.org
X-Gm-Message-State: AB4q+uEQjyPudJ1MXf0vVoQvizWderOqhrhqStNX18z6n4n8Utibqq/9
	a/+W3aGtmXqBP67NwVb6d5CA4vtq5cgVXsco89iuL/jbo6vGi4/8FBrMZK1I2QO6tb4t0renETR
	MPSrcC5nsSCCQqtH20Bin9Dy8OCV9ogQgsQXnycnKKw==
X-Gm-Gg: AZFdTZd/QGiqyhMjxrGlKAx4pXdCrSyiSEG5zzpD/1diIvSXTYKdBXOkL238ojHdJXJ
	tD3OTOMpyLzP6GKk/Udhqz9+f7mdK0+HyhTHdDxWp/2Gqvb9dO8JjBVM0en64djx1yuJhbHd482
	gedGAGIJI/MqptRVumC6ekkfwi1dne8C5028EdXkYr5K+XSQ0M8oOv9l7J1beWo/B0sE1zqUL9D
	KmkD2oCd0MG6eMfdGNJR9qL6t82w3+qdK4ED3WmBnUEknqn7hoxxosa2pg3cYXnCPvSU482QT7I
	oeKULOQtj0WCXbmuLR6lkgunPYRH3gPmXDCKsrSreS1MP8G3vWvduGTZuYSPGN8fYNeoB9DNb/E
	aJGcqsxsmCdEOq1AFqensLUg+/cg60TY6mE6P44MfZQRUVea1QmX3bDl25n/SJ5opEJFkciUCtH
	selcqKN7odrykAQzM=
X-Received: by 2002:a05:690c:e3c5:b0:8b8:db6a:33a7 with SMTP id
 00721157ae682-8b919297edcmr88970547b3.42.1798724324502; Thu, 31 Dec 2026
 05:38:44 -0800 (PST)
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261225174039.3339366-1-luciano@lucianonery.dev> <07faa14c-02cf-43e3-a08b-db380a2ab73b@kernel.org>
In-Reply-To: <07faa14c-02cf-43e3-a08b-db380a2ab73b@kernel.org>
From: Mathieu Poirier <mathieu.poirier@linaro.org>
Date: Thu, 31 Dec 2026 07:38:33 -0600
X-Gm-Features: Aa3M54oyjwe6T9ITmV73DV-TnedtrJ0epploDJ6WN1NzRFRBuFZ4EfdtSofUMWk
Message-ID: <CANLsYkyJbkcuRimHJZTcdTZ5Lu91wGtUynBzSsoVkGPFE73=Hw@mail.gmail.com>
Subject: Re: [PATCH] rpmsg: char: Allow binding through driver_override
To: Danilo Krummrich <dakr@kernel.org>
Cc: Luciano Nery <luciano@lucianonery.dev>, andersson@kernel.org, 
	u.kleine-koenig@baylibre.com, arnaud.pouliquen@foss.st.com, 
	linux-remoteproc@vger.kernel.org, driver-core@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 30 Dec 2026 at 12:32, Danilo Krummrich <dakr@kernel.org> wrote:
>
> On 12/25/26 6:40 PM, Luciano Nery wrote:
> > Since commit 9472d33e3998 ("driver core: Disable driver overriding by
> > default") a driver has to set .support_driver_override to be matched
> > through the driver_override attribute. rpmsg_ctrl and rpmsg_ns do that,
> > because the kernel itself binds them that way, but rpmsg_chrdev does not.
> >
> > rpmsg_chrdev is bound that way from userspace. Its ID table only has the
> > names "rpmsg-raw" and "rpmsg_chrdev", so a channel with any other name
> > gets a /dev/rpmsgN by writing "rpmsg_chrdev" to driver_override and
> > binding the driver. Commit 39e47767ec9b ("rpmsg: Add driver_override
> > device attribute for rpmsg_device") names this as an important use case
> > of the attribute. The demos in OpenAMP's openamp-system-reference bind
> > their channel like this first, and exit when the bind fails [1]. It fails
> > now:
> >
> >   # echo rpmsg_chrdev > /sys/bus/rpmsg/devices/$dev/driver_override
> >   # echo $dev > /sys/bus/rpmsg/drivers/rpmsg_chrdev/bind
> >   bash: echo: write error: No such device
> >   # dmesg | tail -n 1
> >   rpmsg $dev: Denied matching to rpmsg_chrdev via driver override.
> >
> > The driver does not depend on the channel name, so allow it.
> >
> > The bug was found with the help of an AI coding assistant, which also
> > helped write the fix. More exactly, I used an Opus 5.6 orchestrator with
> > Sonnet 5.6 subagents.
> >
> > Tested in QEMU with a module that registers a fake rpmsg channel: the
> > commands above fail without this change, and create /dev/rpmsg0 with it.
> > Not tested with a real remote processor.
>
> Those two paragraphs should go below the '---' separator and not be part of the
> commit message. Otherwise this looks good to me.
>
> > Link: https://github.com/OpenAMP/openamp-system-reference/blob/4cec7f818eb2077ad46851c2a909eaba750f8b92/examples/linux/common/common.c#L66-L138 [1]
> > Fixes: 9472d33e3998 ("driver core: Disable driver overriding by default")
> > Signed-off-by: Luciano Nery <luciano@lucianonery.dev>
> > ---
> > This is the same kind of fix as the opt-ins in "[PATCH 00/10] driver core:
> > Follow-up fixes for driver_override", for a driver which that series does
> > not cover. As the commit in Fixes went through driver-core, I suggest the
> > same tree for this one, with an ack from the rpmsg maintainers.
> > https://lore.kernel.org/r/20261220231616.2142382-1-dakr@kernel.org/
>
> Bjorn, Mathieu, please let me know if you want me to pick this up via the
> driver-core tree together with my other fixes.
>

Please do.

> Thanks,
> Danilo
