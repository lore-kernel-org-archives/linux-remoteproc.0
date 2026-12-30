Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655551;
	b=xZzim5XZbedw6KaDcp2eBzkUKAl5KyWm4g+9QXIV87/rcNv+zitpgb5ucSGBCXYwO6v9
	 sgJUGclyVzWdboV9zTJhnEtAZ6hPVmDPGwxv7QYzRNN7XKN4MtCDJLDesX+LPCPo9LQ17
	 GsT0cIghQ1jeRtRAw6/yZP/EZNdaWwtWVFkRJsGycNsWrtcoyBMtjs2d8XKJslFtoOjYP
	 8bjK4q8H2b2PXHkKaOf2d/A2hz3tXQTSbSy5wECTnejCXaKBdb0fEEz0+msJhQKXDWZeq
	 bh/7wWFakL7kEqv8c5Grx3DJSX+K/fP+n5mb0gSjpM13GUhjNGiEtRziwrQR+h4WMfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655551;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=/eL/upz/f0Z7JTJCcIg9H3K22j6gKB6cgda/5mnt4ko=;
	b=UIo+Qi9tcqZ/sct/rareP2r7D+onOLsXaBnlZAHJ9HkJtkBXw98A7ssZutvObd/OHS+q
	 hqC0mITq1G3swH/FJdto3xneFOS4mIaF74Zk9J9CVF8jUiz7m49u4354MKrbaImLP+0Aq
	 a1RIXPLnSr6zxxTA+PtGYvdjevWkF8lH3bPOI1XeQn1hMLbjGw4Qjl/279RdeLEr7zfFH
	 p8PIcp3sYcf8CRo8QDolaxUwukSMnWNX148jPyhyPd+RwTvOPRyUlvf0v9lZfUdynOdT4
	 0sDvwuNSsNIuPwZlnko+iVZP8tCNy1VRYzS4PT4wYsfW3yMPlI7WVqNHflvBMD/EeeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JDgg1VJm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBC36606A31F
	for <linux-remoteproc@vger.kernel.org>; Wed, 30 Dec 2026 18:32:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JDgg1VJm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A5691F000C2;
	Wed, 30 Dec 2026 18:32:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798655550;
	bh=/eL/upz/f0Z7JTJCcIg9H3K22j6gKB6cgda/5mnt4ko=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=JDgg1VJmC3xugZek0sOhj7Gx3U9aQatPYYgt70ZOEr4++a7c13auayzapSV/ftsVG
	 wLVvKch0krH0WB1gA1oaontrBQAofzIOI7fv5hUTBwe44X2W0T3Twps098YErvvW3R
	 xq9ZvSx5OSsjcpyY1xatZR0JpN2JlmJes/Kcj56lg57gN/ACKMc5HffCq8CDnD1tsM
	 Li85Xv6t8CfgXnmnoev0o5l4Cp7yD00OkBKarSU9rhAKbUrFyf/uFzYrQC0EvKeWon
	 MsKQGLCik4LNoy9Yjq5/c4dk1XR6YgVC+BBfZZwKymvorRT2igiueJaqfbU9nIhOK1
	 jZsPaPWKUKcVA==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id 8C2F2198003A;
	Wed, 30 Dec 2026 13:32:28 -0500 (EST)
Received: from ams-frontend-01 ([10.64.2.36])
  by ams-compute-02.internal (MEProxy); Wed, 30 Dec 2026 13:32:28 -0500
X-ME-Sender: <xms:O041a7UFkKna9DvQ0goDAw_3gL9hRQs6n4vd3StN9C4OaFMsGVD_Tg>
    <xme:O041a2LsAgOwySd4Ri55-eFCSiXjpxfJm9ItM5UaJ81yVfQmHQzON0oe02qieQTeo
    8iStIBqBNn0XpTVZNa9-obgc2bNtpt-gkuiaf47y2btPI_Dp2uD099r>
X-ME-Received: <xmr:O041a7CGFFbYZ4FEFB6DRLJNJqwrJL3KSn82jOo9OOjGH-7NVoOa44t5CzQNHZY7z1k>
X-ME-Proxy-Cause: dmFkZTE1Q2RkHIYSNRHOw8iSmUVZkNhLzfnorDcCSDRZ4Yv0GY2Ov+xJgVLYKfd8GYfPe8
    DPwnK/fHApXWgcLH+6B1GYZit46BHxC6WI9jo2bsAUO29eDl7EQ4wacvmjIUVtTc/4YXNd
    MIsiJTqklvFu1DnqzLpIChA8tXAcMb7KV2Cda52eL/Cu/vDrOcUvmrF087Gnl9UFmYDpKR
    8r/HIj2x/9AZImlNVRRMlA3FWcZHxwBhrFnXaEKK6vrhkzpznxLC8EBHfpqXLdtfJT5Ykd
    OT0FJ9Qz/uV/Bph+4rCJzNo9sRUB+J/Z2hAa/N03MwbNkvcSHtusrHa0rpT6WE7OATB/mG
    0w/uECdbTdOhpVdg3RKd0rH/MECy7WHjLx91bVG4Dycp4RliMcCJdOiu4ODZmEolwad0DZ
    Hc1y2uB6qI1nH18Wrj4OGMkNxn4KpLGVOiXfqi8D4rk5lX8PzkOiMiQGvrMgo7xUTZhYIs
    Xbj+sNRPsv5dbEG3+E0T6qywH1elIBv7soWzh2xqQtZFugrdo+FIdiyJV1OH303u/W/z9g
    jRs1McQ89DrPp24iG7ShucSeGxsosa6gAnpnATdQF/Sr+uvKwNv6m5/j6Tv25O0tjdFAn4
    RlGJNoQGIbyaGhbN/nzgZdaBV9zwduiFZozhH3BG8YySzbcTA93nlR+VKr1Q
X-ME-Proxy: <xmx:PE41a2cujO-KgYA2Lc5swwAzWsOT31eLAk_Rm50VD0JgJvEpUUcWsg>
    <xmx:PE41a6171Iqzt538EOdSE3dATD06m1qWch3odPuU0r9P2g3QAV3kXg>
    <xmx:PE41a9jMsx65pP3dEzi1vWqMNF_MzYe85t2noKutGpzTWml6dwJ_6Q>
    <xmx:PE41azlEv4zGtgJTWRnwBkVxZ8RK4iSNZ79z3_larm6OfeuAWiuXrA>
    <xmx:PE41azYpE48B864dZndoVriBPWstBXSRY1QG_fCj5Uwzxy3z7aDedycM>
Feedback-ID: i78584a88:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 30 Dec 2026 13:32:25 -0500 (EST)
Message-ID: <07faa14c-02cf-43e3-a08b-db380a2ab73b@kernel.org>
Date: Wed, 30 Dec 2026 19:32:25 +0100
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
Subject: Re: [PATCH] rpmsg: char: Allow binding through driver_override
To: Luciano Nery <luciano@lucianonery.dev>, andersson@kernel.org,
 mathieu.poirier@linaro.org
Cc: u.kleine-koenig@baylibre.com, arnaud.pouliquen@foss.st.com,
 linux-remoteproc@vger.kernel.org, driver-core@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <20261225174039.3339366-1-luciano@lucianonery.dev>
From: Danilo Krummrich <dakr@kernel.org>
Content-Language: en-US
In-Reply-To: <20261225174039.3339366-1-luciano@lucianonery.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/25/26 6:40 PM, Luciano Nery wrote:
> Since commit 9472d33e3998 ("driver core: Disable driver overriding by
> default") a driver has to set .support_driver_override to be matched
> through the driver_override attribute. rpmsg_ctrl and rpmsg_ns do that,
> because the kernel itself binds them that way, but rpmsg_chrdev does not.
> 
> rpmsg_chrdev is bound that way from userspace. Its ID table only has the
> names "rpmsg-raw" and "rpmsg_chrdev", so a channel with any other name
> gets a /dev/rpmsgN by writing "rpmsg_chrdev" to driver_override and
> binding the driver. Commit 39e47767ec9b ("rpmsg: Add driver_override
> device attribute for rpmsg_device") names this as an important use case
> of the attribute. The demos in OpenAMP's openamp-system-reference bind
> their channel like this first, and exit when the bind fails [1]. It fails
> now:
> 
>   # echo rpmsg_chrdev > /sys/bus/rpmsg/devices/$dev/driver_override
>   # echo $dev > /sys/bus/rpmsg/drivers/rpmsg_chrdev/bind
>   bash: echo: write error: No such device
>   # dmesg | tail -n 1
>   rpmsg $dev: Denied matching to rpmsg_chrdev via driver override.
> 
> The driver does not depend on the channel name, so allow it.
> 
> The bug was found with the help of an AI coding assistant, which also
> helped write the fix. More exactly, I used an Opus 5.6 orchestrator with
> Sonnet 5.6 subagents.
> 
> Tested in QEMU with a module that registers a fake rpmsg channel: the
> commands above fail without this change, and create /dev/rpmsg0 with it.
> Not tested with a real remote processor.

Those two paragraphs should go below the '---' separator and not be part of the
commit message. Otherwise this looks good to me.

> Link: https://github.com/OpenAMP/openamp-system-reference/blob/4cec7f818eb2077ad46851c2a909eaba750f8b92/examples/linux/common/common.c#L66-L138 [1]
> Fixes: 9472d33e3998 ("driver core: Disable driver overriding by default")
> Signed-off-by: Luciano Nery <luciano@lucianonery.dev>
> ---
> This is the same kind of fix as the opt-ins in "[PATCH 00/10] driver core:
> Follow-up fixes for driver_override", for a driver which that series does
> not cover. As the commit in Fixes went through driver-core, I suggest the
> same tree for this one, with an ack from the rpmsg maintainers.
> https://lore.kernel.org/r/20261220231616.2142382-1-dakr@kernel.org/

Bjorn, Mathieu, please let me know if you want me to pick this up via the
driver-core tree together with my other fixes.

Thanks,
Danilo
