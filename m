Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742274;
	b=SvAWFWnV4sEw7nwgD+bTKd3F7f02EHYNaU9ij+vvinGoEnjkHzA3IS9QofM6DtizcEXL
	 VbylwTTaosJzFfrg89P+sCmq+/9FhrzM8wouCktnCQv4hpFiFswxK63uShg9QawHOofIK
	 YN06XFF3WNxxHwWOjFqZInyRQzq8KeKOnEhZt0/CLbChoB4smgoKF3EyhCsUptGAcydHo
	 0nPLHTLZq0rMbom2KllaXj37+Z7WD2ucYXmgSIG0Z0+775HmGNH6blIhiF20CNvsMMYHw
	 iODyOvpSMYnnFN6uSf9jWjlEWImRtByjOOjy5YKiSvTRvvhEAocLKpC8E4Ye8z3d6pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742274;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ytj8d7jDF6N94mVvBQBdZjiyXjqKK8eONHGMMa3HzLY=;
	b=yseK1Zku1jW/g7G3krexUyFaRKVsM1vlil6DXS6ClDHOIJxNvK1E1AsEuypY4KMIbm+o
	 ZNf+7RonZ3hn8QnCmthXEWTapMEu1KtNqBhU/qbxZ0I5zfMTSKVh6Uq+BdbkOHj3GSr5T
	 kFMKSI85CU9ExPztscLtrGXWxVfF3d9EXK3G/IsrLRT8uLOZCTDULsmv+nh3/tTIIcw1u
	 RFgtS6r0L9Oa2x1zz/cbpCwJR//9gcfw3N2ITQCyPTXGH6nqMqsnK22T74fCjY6PIMi2M
	 Oxkazy2sa7afj5fxgmyh3FoEqMup/Ed+ZgJHYW/rSO1tVUs14F6Vfj2VD05VJKOoTNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=eYsMoby2;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C0CD606A31D
	for <linux-remoteproc@vger.kernel.org>; Tue,  8 Dec 2026 15:04:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C0CD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=eYsMoby2
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8b271e573adso2184734b3a.2
        for <linux-remoteproc@vger.kernel.org>; Tue, 08 Dec 2026 07:04:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796742273; x=1797347073; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ytj8d7jDF6N94mVvBQBdZjiyXjqKK8eONHGMMa3HzLY=;
        b=eYsMoby24GRwijnIwEVNQRM5Kl7CcsGgCzjj0jvbuOLzBFYKihWXodILCR7wE11oVr
         ctzRBTjJrhLbCpeGaauDHL6+HKF2mIjNkYmG7/9Qd85mYowYLiQYiXP1lFl9AckPX8eQ
         ESZzFqjlN6p6DebqZCzTP36X4q3UAOLeE7mJV3BleReHl+aURGj6irfo6ceH3+t4bvZs
         OaC3HsWQIB7OKITsbWbZHljrLANpsVoxkFI7c4xSKgzsp/n49TEaLnc2+89/MxZGo00i
         eXwq4mYiKS2g52RXiw4bEpGUUtNkAVLmssJnfjUdg9vlqK62G/JQ39dt5LlbQIQzOGMQ
         aX4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796742273; x=1797347073;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ytj8d7jDF6N94mVvBQBdZjiyXjqKK8eONHGMMa3HzLY=;
        b=kEcDmRPAgKY4vVJ0w4InGsVZbPum0OEDVVu/H3MhKqGTarNqodfYO4xdQBT0i6KLee
         xnKW576Q4fDh5AZjumYzq/IuyaQUUV4PyR5YyTN7CxPbjk/m0WNheine3SvyKh6EnuQm
         k/ZuW087e/tDuhABsVPioy7wFA58g/vAFljRbt9MnAyR8tdkLheQjFJfieqJI56Y/yVb
         WC5umoAdBkK56mpN/FY+pSXFfBkvqDib/NDGSOMk7PSJ2TA69181LoPQcmhloDGH0/Ui
         zB40KVp+ENmCBrDCwfAcFrFaXmke6NfNsvxMbWvkuORGg84BnU1ScNf+zbw9nsCvZ4Nt
         2ayw==
X-Forwarded-Encrypted: i=1; AL+hErHnlo8L687P30JaGw9nN3lGIp2sTmsNzXX6X08O2PU/uDoup+tm81WfWJwemw6SVo9LaGR1ziqBrYQlr4cU/XLB@vger.kernel.org
X-Gm-Message-State: APuU4Z9BncS2pLh6seB9FisvrV5hC+DqpsYWG97WqyQfKPl+PdkJf+c2
	6F0sOTQpwCxaEw/klGvsOtdFeTFQq1Yc4JzX9bDwcMy2D1QHi4xd/yDZPP0n4OPF1EKb/pp6Yr6
	UZyca
X-Gm-Gg: AZFdTZcdy89seNLyPZ7NO2oZ+VHXEQh+B+ezog3ZxhcX18tdHQ2cN0VXHIeHi/if5CU
	umQEPF8vUB9f0KUYt8WN8KaQsq9Q3qjF9FuBWxA+Ye3LV3oRFB4N4vE28rdGAMDtgGc5CgHsi31
	Rq21p9LuXlAyrxi3QjfphpqFAQmQ1ilTUK2/Pv5whenYgoBuSu14p7XIt6CspwcZggOMd3HclJ2
	EkQbbkLOgMjBL0LnIPbNNalv49wVRqCOP7jPm9NFNTmzHkyTmxZ0RI31VvLomQUV4q/Zx1qngnl
	SdAvRme1xtABIXQN9CHn3L31gvQR2WbS1qysgW/moF9L4HwsmYEwmsr0qq0hA3n/WPE53LSLuL9
	FTt6WCMcpzFj/CinhlMUxHKmA8XBIAmbUzCOTMvONEtu01qs+i4hvJQFQ1bhVx/XcROiOzr4aKs
	1KsUOEI+nflRXBrkmnomM1EBBS6dyJZt92skFlVazaHX2SFzrw1BKJuNTa8gtKKHHiabPAvAX9w
	13hwKFSkXvHFLqUxpEUewgYOGhliZzV3bVEv0zHxodbm3Qp0Fn0NMkCGpjBoPoXbACqSLWQWewP
	J27C7mNsbSsg82ULam8NFCKrUxbYzZcJoDYf21vHE42STeQZ2tQ=
X-Received: by 2002:a05:6a00:230a:b0:8e1:533a:7864 with SMTP id d2e1a72fcca58-8e1533a79acmr7281436b3a.40.1796742272615;
        Tue, 08 Dec 2026 07:04:32 -0800 (PST)
Received: from p14s ([2604:3d09:148c:c800:3cc0:305:3786:f7bb])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e1341ef1d2sm4479727b3a.8.2026.12.08.07.04.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:04:32 -0800 (PST)
Date: Tue, 8 Dec 2026 09:04:29 -0600
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: Chrispine Tinega <dev@chrispinetinega.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
	linux-remoteproc@vger.kernel.org, linux-kernel@vger.kernel.org,
	Francesco Valla <francesco@valla.it>
Subject: Re: [PATCH v3 0/2] remoteproc: k3: Recover a crashed remote core
Message-ID: <axgcffsnh5lsySLk@p14s>
References: <20261122221755.88160-1-dev@chrispinetinega.com>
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
In-Reply-To: <20261122221755.88160-1-dev@chrispinetinega.com>

On Mon, Nov 23, 2026 at 01:17:52AM +0300, Chrispine Tinega wrote:
> A K3 remote core can tell Linux it has crashed by sending RP_MBOX_CRASH,
> but the K3 drivers only log it. Nothing reaches the remoteproc core, so
> the crash is not counted and recovery never runs. The core stays halted
> until the next boot, with its rpmsg channels dead.
> 
> Patch 1 reports the crash with rproc_report_crash() when the core is
> RPROC_RUNNING, and keeps logging it otherwise. This applies to every K3
> remote that uses the common mailbox callback, while leaving IPC-only
> cores and the probe window untouched.
> 
> Patch 2 enables recovery on the M4F when Linux booted it. Its stop is a
> plain reset, so recovery does not need the crashed core to answer. In
> IPC-only mode recovery stays disabled, because it would boot the
> firmware Linux has, which need not be the one started before Linux.
> The R5F and DSP drivers keep recovery disabled. A crashed core there
> moves to RPROC_CRASHED, and can be stopped and started again through
> sysfs. On the R5F, recovery itself would not restart the core yet: the
> reset it needs is applied in unprepare(), which recovery does not call.
> 
> Tested on an AM625 board (BLIIoT BL350) running TI's 6.12 kernel with
> the equivalent change. The M4F runs Zephyr, whose fatal-error handler
> sends RP_MBOX_CRASH. After a forced fault, recovery reset and rebooted
> the M4F in 71 ms, and Linux kept running. Mainline's M4F stop is the
> same plain reset that this test used for a crashed core. The Zephyr
> side is https://github.com/zephyrproject-rtos/zephyr/pull/125770.
> 
> Changes in v3:
> - Patch 1: report the crash only when rproc->state == RPROC_RUNNING, and
>   keep logging it otherwise, so IPC-only cores can still detach cleanly
>   and a crash queued during probe cannot outlive a failed probe.
>   (Sashiko review, pointed out by Francesco)
> - Patch 2: unchanged.
> - Rebased onto rproc-next.
> 
> Changes in v2:
> - Patch 1: drop the duplicate crash print, and note the R5F limit in
>   the commit message. (Francesco)
> - Patch 2: keep recovery disabled in IPC-only mode. (Francesco)
> - Rebased onto rproc-next.
> 
> v2: https://lore.kernel.org/all/20261116184146.1897281-1-dev@chrispinetinega.com/
> v1: https://lore.kernel.org/all/20261109054830.42715-1-dev@chrispinetinega.com/
> 
> Chrispine Tinega (2):
>   remoteproc: k3: Report a remote crash to the remoteproc core
>   remoteproc: k3-m4: Enable crash recovery for a core Linux booted
> 
>  drivers/remoteproc/ti_k3_common.c        | 12 +++++++++---
>  drivers/remoteproc/ti_k3_m4_remoteproc.c |  6 +++++-
>  2 files changed, 14 insertions(+), 4 deletions(-)
>

Applied.

Thanks,
Mathieu
 
> 
> base-commit: f39ba58941efa63e6c7d10d53d183d6077524bdb
> -- 
> 2.53.0
> 
